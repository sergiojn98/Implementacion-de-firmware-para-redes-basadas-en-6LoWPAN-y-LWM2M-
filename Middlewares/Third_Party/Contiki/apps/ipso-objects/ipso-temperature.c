/*
 * Copyright (c) 2015, Yanzi Networks AB.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted provided that the following conditions
 * are met:
 * 1. Redistributions of source code must retain the above copyright
 *    notice, this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright
 *    notice, this list of conditions and the following disclaimer in the
 *    documentation and/or other materials provided with the distribution.
 * 3. Neither the name of the copyright holder nor the names of its
 *    contributors may be used to endorse or promote products derived
 *    from this software without specific prior written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDER AND CONTRIBUTORS
 * "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
 * LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
 * FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
 * COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
 * INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
 * (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
 * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
 * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
 * STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
 * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED
 * OF THE POSSIBILITY OF SUCH DAMAGE.
 */

/**
 * \addtogroup ipso-objects
 * @{
 */

/**
 * \file
 *         Implementation of OMA LWM2M / IPSO Temperature
 * \author
 *         Joakim Eriksson <joakime@sics.se>
 *         Niclas Finne <nfi@sics.se>
 */

/*
 * 2016-09-xx Modified by ST Central Lab (threshold, timer, ...)
 */

#include <stdint.h>
#include "lwm2m-object.h"
#include "lwm2m-engine.h"
#include "er-coap-engine.h"  // tu archivo
#include "stm32f4xx_hal.h"
#include "i2c.h"

#define TEMPERATURE_NOTIFICATION_THRESH 100
#define TEMPERATURE_TIMER 60

#define T9602_I2C_ADDR  0x28  // Dirección I2C del sensor
static struct ctimer periodic_timer;
static int32_t min_temp;
static int32_t max_temp;
static int read_temp(int32_t *value);
static int temp(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize);
static int reset_minmax(lwm2m_context_t *ctx, const uint8_t *arg, size_t len,
                        uint8_t *outbuf, size_t outlen);

/*---------------------------------------------------------------------------*/
LWM2M_RESOURCES(temperature_resources,
  LWM2M_RESOURCE_CALLBACK(5700, { temp, NULL, NULL }),
  LWM2M_RESOURCE_STRING(5701, "Celsius"),
  LWM2M_RESOURCE_FLOATFIX(5603, -50 * LWM2M_FLOAT32_FRAC),
  LWM2M_RESOURCE_FLOATFIX(5604, 80 * LWM2M_FLOAT32_FRAC),
  LWM2M_RESOURCE_FLOATFIX_VAR(5601, &min_temp),
  LWM2M_RESOURCE_FLOATFIX_VAR(5602, &max_temp),
  LWM2M_RESOURCE_CALLBACK(5605, { NULL, NULL, reset_minmax }),
);

LWM2M_INSTANCES(temperature_instances,
  LWM2M_INSTANCE(0, temperature_resources));

LWM2M_OBJECT(temperature, 3303, temperature_instances);
static int
temp(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize)
{
  int32_t value;
  if(read_temp(&value)) {
    return ctx->writer->write_float32fix(ctx, outbuf, outsize,
                                         value, LWM2M_FLOAT32_BITS);
  }
  return 0;
}

/*---------------------------------------------------------------------------*/
static int
reset_minmax(lwm2m_context_t *ctx, const uint8_t *arg, size_t len,
             uint8_t *outbuf, size_t outlen)
{
  int32_t value;
  if(read_temp(&value)) {
    if(value < min_temp) {
      min_temp = value;
      lwm2m_object_notify_observers(&temperature, "/0/5601");
    }
    if(value > max_temp) {
      max_temp = value;
      lwm2m_object_notify_observers(&temperature, "/0/5602");
    }
  }
  return 0;
}

/*---------------------------------------------------------------------------*/
static int
read_temp(int32_t *value)
{
  uint8_t data[4];
  uint16_t raw_temp;
  float temp_c;

  if(HAL_I2C_Master_Receive(&hi2c1, T9602_I2C_ADDR << 1, data, 4, HAL_MAX_DELAY) != HAL_OK) {
    printf("❌ Error al leer T9602\n");
    return 0;
  }

  raw_temp = ((uint16_t)data[2] << 6) | (data[3] >> 2);
  temp_c = ((float)raw_temp / 99.29f) - 40.0f;

  *value = (int32_t)(temp_c * LWM2M_FLOAT32_FRAC);

  if(*value < min_temp) {
    min_temp = *value;
    lwm2m_object_notify_observers(&temperature, "/0/5601");
  }
  if(*value > max_temp) {
    max_temp = *value;
    lwm2m_object_notify_observers(&temperature, "/0/5602");
  }

  return 1;
}

/*---------------------------------------------------------------------------*/
static void
handle_periodic_timer(void *ptr)
{
  static int32_t last_value = -50 * LWM2M_FLOAT32_FRAC;
  int32_t v;

  if(read_temp(&v)) {
      lwm2m_object_notify_observers(&temperature, "/0/5700");
      printf(" Notificando temperatura periódica");
    }

    ctimer_reset(&periodic_timer);
}


/*---------------------------------------------------------------------------*/
void ipso_temperature_init(void)
{
  int32_t v;

  min_temp = 80 * LWM2M_FLOAT32_FRAC;
  max_temp = -50 * LWM2M_FLOAT32_FRAC;


  lwm2m_engine_register_object(&temperature);

  read_temp(&v);  // valor inicial
  ctimer_set(&periodic_timer, CLOCK_SECOND * TEMPERATURE_TIMER, handle_periodic_timer, NULL);
}


