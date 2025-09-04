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
 *         Implementation of OMA LWM2M / IPSO button as a digital input
 * \author
 *         Joakim Eriksson <joakime@sics.se>
 *         Niclas Finne <nfi@sics.se>
 */

/*
 * 2016-09-xx Modified by ST Central Lab to support Polarity/Edge/Debounce settings
 */

#include "contiki.h"
#include "lwm2m-object.h"
#include "lwm2m-engine.h"
#include "er-coap-engine.h"
#include <stdlib.h>
#include <stdio.h>
/*---------------------------------------------------------------------------*/
static int reset_counter(lwm2m_context_t *ctx, const uint8_t *arg, size_t len,
                         uint8_t *outbuf, size_t outlen);
/*---------------------------------------------------------------------------*/
#define DEBUG 1
#if DEBUG
#define PRINTF(...) printf(__VA_ARGS__)
#else
#define PRINTF(...)
#endif
/*---------------------------------------------------------------------------*/
PROCESS(button_notify_process, "Button Notify Process");
/*---------------------------------------------------------------------------*/
static int input_state = 0;
static int polarity = 0;
static int32_t counter = 0;
static int32_t edge_selection = 3;
static int32_t debounce_time = 10;
/*---------------------------------------------------------------------------*/
static int
read_state(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize)
{
  int value = (polarity == 0) ? input_state : !input_state;
  PRINTF("Read button state (polarity=%d, state=%d): %d\n",
         polarity, input_state, value);
  return ctx->writer->write_boolean(ctx, outbuf, outsize, value);
}

static int
read_pol(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize)
{
  return ctx->writer->write_boolean(ctx, outbuf, outsize, polarity);
}

static int
write_pol(lwm2m_context_t *ctx, const uint8_t *inbuf, size_t insize,
          uint8_t *outbuf, size_t outsize)
{
  int value;
  size_t len = ctx->reader->read_boolean(ctx, inbuf, insize, &value);
  polarity = value;
  return len;
}

static int
read_dbt(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize)
{
  return ctx->writer->write_int(ctx, outbuf, outsize, debounce_time);
}

static int
write_dbt(lwm2m_context_t *ctx, const uint8_t *inbuf, size_t insize,
          uint8_t *outbuf, size_t outsize)
{
  int32_t value;
  size_t len = ctx->reader->read_int(ctx, inbuf, insize, &value);
  debounce_time = value;
  return len;
}

static int
read_edg(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize)
{
  return ctx->writer->write_int(ctx, outbuf, outsize, edge_selection);
}

static int
write_edg(lwm2m_context_t *ctx, const uint8_t *inbuf, size_t insize,
          uint8_t *outbuf, size_t outsize)
{
  int32_t value;
  size_t len = ctx->reader->read_int(ctx, inbuf, insize, &value);
  edge_selection = value;
  return len;
}
/*---------------------------------------------------------------------------*/
LWM2M_RESOURCES(button_resources,
  LWM2M_RESOURCE_CALLBACK(5500, { read_state, NULL, NULL }),        // Input State
  LWM2M_RESOURCE_INTEGER_VAR(5501, &counter),                       // Counter
  LWM2M_RESOURCE_CALLBACK(5502, { read_pol, write_pol, NULL }),     // Polarity
  LWM2M_RESOURCE_CALLBACK(5503, { read_dbt, write_dbt, NULL }),     // Debounce
  LWM2M_RESOURCE_CALLBACK(5504, { read_edg, write_edg, NULL }),     // Edge selection
  LWM2M_RESOURCE_CALLBACK(5505, { NULL, NULL, reset_counter }),     // Reset counter
  LWM2M_RESOURCE_STRING(5751, "Button")                             // Application Type
);

LWM2M_INSTANCES(button_instances,
  LWM2M_INSTANCE(0, button_resources));
LWM2M_OBJECT(button, 3200, button_instances);
/*---------------------------------------------------------------------------*/
static int
reset_counter(lwm2m_context_t *ctx, const uint8_t *arg, size_t len,
              uint8_t *outbuf, size_t outlen)
{
  counter = 0;
  lwm2m_object_notify_observers(&button, "/0/5501");
  return 0;
}
/*---------------------------------------------------------------------------*/
void
ipso_button_init(void)
{
  lwm2m_engine_register_object(&button);
  srand(clock_time()); // semilla para la simulación
  process_start(&button_notify_process, NULL);
}
/*---------------------------------------------------------------------------*/
PROCESS_THREAD(button_notify_process, ev, data)
{
  static struct etimer timer;
  static int last_state = -1;

  PROCESS_BEGIN();

  etimer_set(&timer, CLOCK_SECOND * 30); // cada 30 segundos

  while(1) {
    PROCESS_WAIT_EVENT_UNTIL(etimer_expired(&timer));

    // Simula botón: 1 (presionado) o 0 (liberado)
    input_state = rand() % 2;

    if(input_state != last_state) {
      counter++;
      lwm2m_object_notify_observers(&button, "/0/5500"); // estado
      lwm2m_object_notify_observers(&button, "/0/5501"); // contador
      last_state = input_state;
      PRINTF(">>> Simulación botón: estado=%d, contador=%ld\n", input_state, counter);
    }

    etimer_reset(&timer);
  }

  PROCESS_END();
}

/*---------------------------------------------------------------------------*/
/** @} */
