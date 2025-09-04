#include "contiki.h"
#include "lwm2m-engine.h"
#include <stdio.h>
#include <string.h>

/*------------------- Variables del Objeto -------------------*/
static char network_type[] = "802.15.4 6LowPAN";

/* Physical Interface - string RW */
static char physical_interface_buf[18] = "00:12:4b:00:ab:cd:ef:01";
static uint16_t physical_interface_len = 17;

/* RSSI y Noise Floor - floatfix */
static int32_t rssi_value = -60 * LWM2M_FLOAT32_FRAC;
static int32_t noise_floor_value = -95 * LWM2M_FLOAT32_FRAC;

/* Parent Address - múltiples strings */
#define MAX_PARENTS 4
static char parent_buf[MAX_PARENTS][40] = {
  "fe80::abcd",
  "fe80::1234"
};
static uint16_t parent_lens[MAX_PARENTS] = {12, 12};
static uint16_t parent_count = 2;

/* IP Address - múltiples strings */
#define MAX_IPS 4
static char ip_buf[MAX_IPS][40] = {
  "fd00::1",
  "fd00::2"
};
static uint16_t ip_lens[MAX_IPS] = {8, 8};
static uint16_t ip_count = 2;

/*------------------- Callbacks para floatfix -------------------*/
static int get_rssi(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_float32fix(ctx, outbuf, outsize, rssi_value, LWM2M_FLOAT32_BITS);
}

static int get_noise_floor(lwm2m_context_t *ctx, uint8_t *outbuf, size_t outsize) {
  return ctx->writer->write_float32fix(ctx, outbuf, outsize, noise_floor_value, LWM2M_FLOAT32_BITS);
}

/*------------------- Recursos -------------------*/
LWM2M_RESOURCES(mesh_connectivity_resources,
  LWM2M_RESOURCE_STRING(0, network_type),
  LWM2M_RESOURCE_STRING(24, physical_interface_buf),
  LWM2M_RESOURCE_CALLBACK(30, { get_rssi, NULL, NULL }),
  LWM2M_RESOURCE_CALLBACK(31, { get_noise_floor, NULL, NULL }),
  //LWM2M_RESOURCE_STRING_VAR_ARR(23, parent_count, sizeof(parent_buf[0]), parent_lens, parent_buf),
  //LWM2M_RESOURCE_STRING_VAR_ARR(26, ip_count, sizeof(ip_buf[0]), ip_lens, ip_buf)
);

/*------------------- Instancias y Objeto -------------------*/
LWM2M_INSTANCES(mesh_connectivity_instances,
  LWM2M_INSTANCE(0, mesh_connectivity_resources)
);

LWM2M_OBJECT(mesh_connectivity, 3447, mesh_connectivity_instances);

/*------------------- Inicialización -------------------*/
void ipso_mesh_connectivity_init(void) {
  lwm2m_engine_register_object(&mesh_connectivity);
}
