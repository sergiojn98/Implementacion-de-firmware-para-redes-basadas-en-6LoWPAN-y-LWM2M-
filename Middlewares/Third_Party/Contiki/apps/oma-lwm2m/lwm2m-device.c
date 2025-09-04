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
 * \addtogroup oma-lwm2m
 * @{
 */

/**
 * \file
 *         Implementation of the Contiki OMA LWM2M device
 * \author
 *         Joakim Eriksson <joakime@sics.se>
 *         Niclas Finne <nfi@sics.se>
 */

/*
 * 2016-09-xx Modified by ST Central Lab: serial_number and NODE_UNIQUE_ID
 */

#include "lwm2m-object.h"
#include "lwm2m-device.h"
#include "lwm2m-engine.h"
#include "lib/random.h"
#define DEBUG 1
#if DEBUG
#include <stdio.h>
#define PRINTF(...) printf(__VA_ARGS__)
#else
#define PRINTF(...)
#endif
unsigned char serial_number[20]="6e33";//MGR

#define LWM2M_DEVICE_MANUFACTURER "CEDINT"
#define LWM2M_DEVICE_MODEL_NUMBER "1234"
#define LWM2M_DEVICE_FIRMWARE_VERSION "3.17.9"
#define LWM2M_DEVICE_TYPE "Sensor"
#define LWM2M_DEVICE_HW_VERSION "v1.0"
#define LWM2M_DEVICE_SW_VERSION "v1.1"
#define LWM2M_DEVICE_BINDING_MODES "U"

// Variables
static int32_t time_offset = 0;
static int32_t device_error_code[5] = { 0 };
static uint8_t device_error_count = 1;
static char utc_offset[6] = "+01:00";
static char timezone[32] = "Europe/Madrid";
static uint32_t memory_free = 1024;
static uint32_t memory_total = 2048;
static int battery_level = 85;
static int pwr_voltage = 3300;
static int pwr_current = 50;

/*---------------------------------------------------------------------------*/
// READ functions
static int read_error_code(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  uint16_t index = ctx->object_instance_index;
  if(index >= device_error_count) return 0;
  return ctx->writer->write_int(ctx, outbuf, outsize, device_error_code[index]);
}

static int read_lwtime(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_int(ctx, outbuf, outsize, time_offset + clock_seconds());
}

static int read_battery(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_int(ctx, outbuf, outsize, battery_level);
}

static int read_voltage(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_int(ctx, outbuf, outsize, pwr_voltage);
}

static int read_current(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_int(ctx, outbuf, outsize, pwr_current);
}

static int read_memfree(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_int(ctx, outbuf, outsize, memory_free);
}

static int read_memtotal(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_int(ctx, outbuf, outsize, memory_total);
}

static int read_utc_offset(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_string(ctx, outbuf, outsize, utc_offset, strlen(utc_offset));
}

static int write_utc_offset(lwm2m_context_t *ctx, const uint8_t *inbuf, size_t insize,
                            uint8_t *outbuf, size_t outsize) {
  size_t len = ctx->reader->read_string(ctx, inbuf, insize, utc_offset, sizeof(utc_offset));
  return len;
}

static int read_timezone(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_string(ctx, outbuf, outsize, timezone, strlen(timezone));
}

static int write_timezone(lwm2m_context_t *ctx, const uint8_t *inbuf, size_t insize,
                          uint8_t *outbuf, size_t outsize) {
  size_t len = ctx->reader->read_string(ctx, inbuf, insize, timezone, sizeof(timezone));
  return len;
}

// WRITE time
static int set_lwtime(lwm2m_context_t *ctx, const uint8_t *inbuf, size_t insize,
                      uint8_t *outbuf, size_t outsize) {
  int32_t lw_time;
  size_t len = ctx->reader->read_int(ctx, inbuf, insize, &lw_time);
  if(len == 0) {
    PRINTF("FAIL: could not read time '%*.s'\n", (int)insize, inbuf);
  } else {
    time_offset = lw_time - clock_seconds();
  }
  return len;
}

// EXECUTE handlers
#ifdef PLATFORM_REBOOT
static struct ctimer reboot_timer;
static void do_the_reboot(void *ptr) {
  PRINTF("Device will reboot!\n");
}
static int reboot(lwm2m_context_t *ctx, const uint8_t *arg, size_t argsize,
                  uint8_t *outbuf, size_t outsize) {
  ctimer_set(&reboot_timer, CLOCK_SECOND / 2, do_the_reboot, NULL);
  return 0;
}
#endif

void PLATFORM_FACTORY_DEFAULT(void) {
  // Stub: no hace nada aún
}
static int factory_reset(lwm2m_context_t *ctx, const uint8_t *arg, size_t arg_size,
                         uint8_t *outbuf, size_t outsize) {
  PRINTF("Factory reset triggered\n");
  PLATFORM_FACTORY_DEFAULT();
  return 0;
}


/*---------------------------------------------------------------------------*/
LWM2M_RESOURCES(device_resources,
  LWM2M_RESOURCE_STRING(0, LWM2M_DEVICE_MANUFACTURER),
  LWM2M_RESOURCE_STRING(1, LWM2M_DEVICE_MODEL_NUMBER),
  LWM2M_RESOURCE_STRING(2, (char *)serial_number),
  LWM2M_RESOURCE_STRING(3, LWM2M_DEVICE_FIRMWARE_VERSION),
  LWM2M_RESOURCE_CALLBACK(4, { NULL, NULL, reboot }),
  LWM2M_RESOURCE_CALLBACK(5, { NULL, NULL, factory_reset }),
  LWM2M_RESOURCE_INTEGER(6, 1), // Available Power Sources = DC
  LWM2M_RESOURCE_CALLBACK(7, { read_voltage, NULL, NULL }),
  LWM2M_RESOURCE_CALLBACK(8, { read_current, NULL, NULL }),
  LWM2M_RESOURCE_CALLBACK(9, { read_battery, NULL, NULL }),
  LWM2M_RESOURCE_CALLBACK(10, { read_memfree, NULL, NULL }),
  LWM2M_RESOURCE_CALLBACK(11, { read_error_code, NULL, NULL }),
  LWM2M_RESOURCE_CALLBACK(13, { read_lwtime, set_lwtime, NULL }),
  LWM2M_RESOURCE_CALLBACK(14, { read_utc_offset, write_utc_offset, NULL }),
  LWM2M_RESOURCE_CALLBACK(15, { read_timezone, write_timezone, NULL }),
  LWM2M_RESOURCE_STRING(16, LWM2M_DEVICE_BINDING_MODES),
  LWM2M_RESOURCE_STRING(17, LWM2M_DEVICE_TYPE),
  LWM2M_RESOURCE_STRING(18, LWM2M_DEVICE_HW_VERSION),
  LWM2M_RESOURCE_STRING(19, LWM2M_DEVICE_SW_VERSION),
  LWM2M_RESOURCE_CALLBACK(21, { read_memtotal, NULL, NULL })
);
LWM2M_INSTANCES(device_instances, LWM2M_INSTANCE(0, device_resources));
LWM2M_OBJECT(device, 3, device_instances);
/*---------------------------------------------------------------------------*/
PROCESS(send_battery_notify_process, "Notify /3/0/9 every 60 seconds");

PROCESS_THREAD(send_battery_notify_process, ev, data)
{
  static struct etimer timer;

  PROCESS_BEGIN();
  etimer_set(&timer, 100 * CLOCK_SECOND);

  while(1) {
    PROCESS_WAIT_EVENT_UNTIL(etimer_expired(&timer));

    // Generar nivel de batería aleatorio entre 20 y 100
    battery_level = 20 + (random_rand() % 81);  // 20–100
    // Notificar el cambio al servidor
    lwm2m_object_notify_observers(&device, "/0/9");
    lwm2m_object_notify_observers(&device, "/0/0");
    lwm2m_object_notify_observers(&device, "/0/1");
    lwm2m_object_notify_observers(&device, "/0/3");
    lwm2m_object_notify_observers(&device, "/0/2");
    lwm2m_object_notify_observers(&device, "/0/13");
    lwm2m_object_notify_observers(&device, "/0/14");
    lwm2m_object_notify_observers(&device, "/0/15");
    PRINTF(">>> Notificación enviada de /3/0/9: batería = %d%%\n", battery_level);

    etimer_reset(&timer);
  }

  PROCESS_END();
}
void
lwm2m_device_init(void)
{
  /**
   * Register this device and its handlers - the handlers
   * automatically sends in the object to handle.
   */
  memset(serial_number, 0x00, sizeof(serial_number));
  NODE_UNIQUE_ID(serial_number);//MGR

  PRINTF("*** Init lwm2m-device\n");
  printf("Serial number is\n'%s'\n", serial_number);
   
  lwm2m_engine_register_object(&device);
  //process_start(&send_battery_notify_process, NULL);
}
/*---------------------------------------------------------------------------*/
/** @} */
