ifneq ($(KERNELRELEASE),)

obj-m := s9083s.o

s9083s-y := \
	nic/action.o \
	nic/adhoc.o \
	nic/ap.o \
	nic/assoc.o \
	nic/auth.o \
	nic/efuse.o \
	nic/fw_download.o \
	nic/hw_ctrl.o \
	nic/hw_info.o \
	nic/ie.o \
	nic/local_config.o \
	nic/lps.o \
	nic/mcu_cmd.o \
	nic/mlme.o \
	nic/nic.o \
	nic/nic_io.o \
	nic/p2p/p2p.o \
	nic/p2p/p2p_frame_mgt.o \
	nic/p2p/p2p_proto_mgt.o \
	nic/p2p/p2p_wfd.o \
	nic/p2p/p2p_wowlan.o \
	nic/rx.o \
	nic/scan.o \
	nic/sec.o \
	nic/sec_arc4.o \
	nic/sec_tkip.o \
	nic/sec_wep.o \
	nic/tx.o \
	nic/utility/wf_msg.o \
	nic/utility/wf_que.o \
	nic/utility/wf_timer.o \
	nic/wdn.o \
	nic/wf_80211.o \
	nic/wlan_mgmt.o \
	os/linux/cfg80211/wf_cfg80211.o \
	os/linux/hif/cfg_parse.o \
	os/linux/hif/hif.o \
	os/linux/hif/hif_io.o \
	os/linux/hif/hif_queue.o \
	os/linux/hif/sdio.o \
	os/linux/iw/iw.o \
	os/linux/iw/iw_func.o \
	os/linux/iw/iw_priv_func.o \
	os/linux/netdev/ndev_linux.o \
	os/linux/os_porting/wf_os_api_file.o \
	os/linux/os_porting/wf_os_api_lock.o \
	os/linux/os_porting/wf_os_api_mix.o \
	os/linux/os_porting/wf_os_api_sema.o \
	os/linux/os_porting/wf_os_api_thread.o \
	os/linux/os_porting/wf_os_api_timer.o \
	os/linux/os_porting/wf_os_api_workqueue.o \
	os/linux/proc.o \
	os/linux/pwr/power_rich100.o \
	os/linux/rx_linux.o \
	os/linux/tx_linux.o

ccflags-y := -O1 -Wno-implicit-fallthrough
ccflags-y += -I$(src)/nic -I$(src)/nic/ars -I$(src)/nic/p2p -I$(src)/nic/utility
ccflags-y += -I$(src)/os -I$(src)/os/linux -I$(src)/os/linux/cfg80211
ccflags-y += -I$(src)/os/linux/hif -I$(src)/os/linux/iw -I$(src)/os/linux/mp
ccflags-y += -I$(src)/os/linux/netdev -I$(src)/os/linux/os_porting -I$(src)/os/linux/pwr
ccflags-y += -D__linux__ -DWF_VERSION='"0x0DDF"' -DWF_DEBUG_LEVEL=0x0F
ccflags-y += -DCONFIG_LITTLE_ENDIAN -DCONFIG_RICHV100 -DCONFIG_SDIO_FLAG
ccflags-y += -DCONFIG_SOFT_RX_AGGREGATION -DCONFIG_ARS_FIRMWARE_SUPPORT -DMCU_CMD_MAILBOX
ccflags-y += -DCONFIG_IOCTL_CFG80211 -DCONFIG_IOCTL_WEXT -DWF_USE_CFG80211_STA_EVENT
ccflags-y += -DCFG_ENABLE_AP_MODE -DCFG_ENABLE_ADHOC_MODE -DCFG_ENABLE_MONITOR_MODE
ccflags-y += -DWF_WEP_AUTH_ENABLE_WEXT

else

KSRC ?= /lib/modules/$(shell uname -r)/build

all:
	$(MAKE) -C $(KSRC) M=$(CURDIR) modules

clean:
	$(MAKE) -C $(KSRC) M=$(CURDIR) clean

.PHONY: all clean

endif
