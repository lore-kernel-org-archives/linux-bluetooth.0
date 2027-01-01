Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782711;
	b=sm7s3GznL6e7diJt7pD+4+bqFaA8issuQrPqnONrDdjzjnitLb6z6/hvEo1DPzLeHxPq
	 4/GFbQhWSbrXw+fgbxj/YvHBGwLFBuW/IAwRjjRMeJPaLzBCtHWDvW3Vp0I4lKKwMb6Zf
	 lsT5jY41h6ECu6hshy34DUv1xn+U+VQc7dzYiHiUT2GIyxqGMeYRP6Sg+FqY6a8N9DiVu
	 xFsrStUWMvImr8DL2esYY+zACaC2kecde6r6wVfZVfQgNk4blsSKFQl891NP8/xp/+roG
	 IJU2di6EclHvWNCFeHZ2R1sjaW9pRYaFvkbZAGcKDrQZW/6xP5Zg6NThl5g/0y/BtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vfZ3yZl62Vd/bx3Byr2E6WIWInmPRzIA0sqPFsHSRPk=;
	b=XzMpov+y3xKV44OqXY9PRIy5VmHS5j0z3qGP7iNY0VAIIijRvJRU5ACdKbDyzHzlXKH3
	 /ptfIchfOhXVb4BLB1X8Rn2e9OHc1sIDs7rFj4qavX7tovc02BYuH4eZTbC6RgAdBPIpu
	 MirwmTA+nL0iMDVdtGSWxVDER1sI4uSq0YFV/Sqfc+9oSLkLZyfp1zLZuocEXjuSgM44q
	 GIj86nWG+6GR2+Fuk36vfoep3hZ5U090zc/g+Eth3pC2bDpEJOGDcKiRZkjCGE4oQ/w3U
	 Y86/SJR1ktAUoljjss9rH9m1XnUQBsIcMcT8Y7qYYyMqVbFH5hX/U9sM9gUd2LdPIFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEKl9Vg5;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5C7606A683
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 05:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEKl9Vg5
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3bc15456ac1so2381095a91.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 21:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798782710; x=1799387510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfZ3yZl62Vd/bx3Byr2E6WIWInmPRzIA0sqPFsHSRPk=;
        b=dEKl9Vg5+9mAo4frKi2cv1MB1YUBIgl2Q0tZyHDxhEBb7wr+FJV8Mu4qCIZ1EAz+t7
         5mvn7VrdwLTCqcyLURBvKG886VgW49S5qtKyrliiFmkI+YW0mveM0ax9aUVac7pTQ/IK
         IVuvVfUmgarJ0mt5rxE8qsPNZb0bnxItIZQSdxFIY5v9/n/AaZ8vAmgRqgTJTf3JcYaF
         5431TJ4cBtGqi/72LUvyUnvHwhhpqrw1L7NRnuoWwOEUTCNnc2pUNJz621TyouKb2m8r
         U1nF72KWCdbuj0FRhlt+YBoP3zdQDQjFFe0gMAiPar9I7clGWyEYqHu2VvkwlQtFSQ61
         oqUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782710; x=1799387510;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfZ3yZl62Vd/bx3Byr2E6WIWInmPRzIA0sqPFsHSRPk=;
        b=RXEXiGGL2HonZJy3a6OYRSsHh1ACv00u6ZR0COOF9NPDejFexj91Pr47HeiTQoakUp
         O0XMtlnzCSKzXSZ96nBKeavZ16fec0dEJb8hKdrqghd0SIU5RxrxVp2JPpdhoDZFi2ys
         BHPc+hVss3P9EXd1ywvdL3FkCQuilDYVKLUw79kXUvQV/uV1MFP4F/PJUd/6wUAL7V16
         Eigr8E88MUdrcY14YimW7Zx/64oFFL4leYPWGBjVPvs83wfjmHnVlLGnhgx0fMVSBrMC
         CUmEL9T6CsqWJ77Uc+in4zBPrSq6vjuSl3SdnF3UoESp2mSiOePfVYm6GKA84k/K6b4r
         b09w==
X-Forwarded-Encrypted: i=1; AL+hErFEog84MbWpAjyuLnEGV/RmE0PBiS/Be1wpjIBS75WXO7jjMzy9wPPio9GVccl0ef9t7m0BVirfyoq3OzVl+Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBT8cHU2RgT2bkpgYsIftxzlM2/tcDIWWynkgdAIpQlUh0i5Vb
	uV9IHfH0ohy6bo68PrJBJQOvDNYLvXtsOgqs0pgU3j5NghZY2NRrOTD5
X-Gm-Gg: AZFdTZc5MlRSQAB7xYkJ8vWJn7dDeUiIU8qt77lECp66++ZQ/qGpwX0NXBugYxd/R2/
	yakYCIFbn7PnB5uxvB+zEqcQKs5WfMmN3x7Ew4FdACsuJArA/73t0Akx0NXUWJa6VShvFiR1Hd/
	IO+egLG/SBxXZisCBFc6zldLHeeJuTzdeXc8jsH03Psvfc/BRv1bp3H+lQ/cpEz8FOfSZXSsoGn
	/DEM3irOMWIpUvWaw9n/s8xzGpeW+y9UkHOT8AF870dOfEABcd/JnCHdVySnwmu//czJOQ/ggVv
	egfWiJBOYc/gkrVSPa+BMyBytqUCk7P5tQFuovnpPuxTJ+BeIzOmc0b015wX36XQATtzE7rLOEM
	usDrjORmrFItM4ddnZNuLmd8YG8JpNttSKIlOc/KesOSaTFqqezyYNZYVV230CyLF8XOsisyOCR
	Iv2veVhDYJw87fSBZqKD331dYAAG0l8acaGTdSmujWcWNKEpddmD+MIiBYbSy8LqTNNihFCYyuK
	UKVmC8tQvxHxh9jaoXkdFXuhiZ7uEcxHev9O5sbSsMBYztM2h9L5KWZHYuNtsaFqiLSVC/jOWig
	HdhorAM0j1AnMIZQd/ZQhByrROdYqJLXWi9fprtdUHdVl+wNd49z03W2pRA=
X-Received: by 2002:a17:90b:2745:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3bbbbad0dc6mr24277424a91.63.1798782709414;
        Thu, 31 Dec 2026 21:51:49 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm35918237a91.7.2026.12.31.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:51:49 -0800 (PST)
From: l1za0.sec@gmail.com
To: marcel@holtmann.org
Cc: luiz.dentz@gmail.com,
	pav@iki.fi,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: ISO: mark new connections as not holding hcon
Date: Fri,  1 Jan 2027 13:51:37 +0800
Message-Id: <20270101055137.3792778-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Haocheng Yu <l1za0.sec@gmail.com>

New incoming ISO connections do not hold an hcon reference until a
socket is attached. Mark them dropped initially, so releasing an
unattached connection does not drop an unowned reference. Socket
attachment already clears the flag after acquiring the reference.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: fdfde532ab1c ("Bluetooth: ISO: fix refcounting of iso_conn")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
Testing:

Validated on Linux 7.4.0-rc7 at the base commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64 guest
(-machine q35, 512 MiB, one vCPU, no disk or network device). The
guest used a virtual LE-only controller exposed by hci_vhci, with
CONFIG_BT=y, CONFIG_BT_LE=y, CONFIG_BT_HCIVHCI=y, CONFIG_DEBUG_FS=y and
CONFIG_FUNCTION_TRACER=y. No memory sanitizer was used.

The test creates an AF_BLUETOOTH/BTPROTO_ISO broadcast listening socket
with deferred setup and lets the kernel issue LE Periodic Advertising
Create Sync. The virtual controller replies with Command Status success
and then delivers a successful LE PA Sync Established event (sync
handle 0x42), creating the child PA_LINK connection.

Before any complete periodic advertising report sets
HCI_CONN_PA_SYNC on the child, the controller sends a BIGInfo report.
The kernel reaches iso_connect_cfm() -> iso_conn_add() ->
iso_conn_ready(). The new iso_conn has not taken an hcon reference, and
the PA_SYNC-specific parent lookup is not selected yet. The fallback
lookup does not find the listener whose destination is non-any. The
outer iso_conn_put() frees the unattached object, and iso_conn_free()
calls hci_conn_drop() on the child, changing its refcnt from 0 to -1.

The controller then sends a complete periodic advertising report. This
sets PA_SYNC, makes the child acceptable to a listening parent, and
allows accept() to return a child socket. Closing that socket should
drop its reference from 1 to 0, but the earlier unowned drop has
already underflowed the count. The final reference drop therefore
leaves -1 and does not schedule the disconnect work.

In five clean baseline boots, the public HCIGETCONNLIST ioctl reported
the child PA_LINK connection (handle 0x0f01, state 2) 1.5 seconds after
closing both sockets. Function tracing confirmed the untracked release
path:

hci_le_big_info_adv_report_evt -> iso_connect_cfm -> iso_conn_add ->
iso_conn_put

With the patch applied, the same initramfs and event sequence were used
in ten fresh boots. In all ten runs, after the child socket was closed,
hci_conn_timeout ran for both the listener and the child, and
HCIGETCONNLIST contained no PA_LINK connections.

 net/bluetooth/iso.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -250,6 +250,7 @@
 		return NULL;
 	}
 
+	set_bit(ISO_CONN_DROPPED, conn->flags);
 	kref_init(&conn->ref);
 	spin_lock_init(&conn->lock);
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0


===== iso_pa_probe.c =====

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <sched.h>
#include <stddef.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/poll.h>
#include <sys/reboot.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/sysmacros.h>
#include <sys/types.h>
#include <sys/uio.h>
#include <time.h>
#include <unistd.h>

#ifndef AF_BLUETOOTH
#define AF_BLUETOOTH 31
#endif
#define BTPROTO_HCI 1
#define BTPROTO_ISO 8
#define SOL_BLUETOOTH 274
#define BT_DEFER_SETUP 7
#define BT_ISO_QOS 17
#define BDADDR_LE_PUBLIC 1

#define HCI_COMMAND_PKT 0x01
#define HCI_EVENT_PKT 0x04
#define HCI_VENDOR_PKT 0xff
#define HCIDEVUP _IOW('H', 201, int)
#define HCIGETCONNLIST _IOR('H', 212, int)

#define HCI_OP_READ_LOCAL_VERSION 0x1001
#define HCI_OP_READ_LOCAL_COMMANDS 0x1002
#define HCI_OP_READ_LOCAL_FEATURES 0x1003
#define HCI_OP_READ_BUFFER_SIZE 0x1005
#define HCI_OP_READ_BD_ADDR 0x1009
#define HCI_OP_RESET 0x0c03
#define HCI_OP_LE_READ_BUFFER_SIZE 0x2002
#define HCI_OP_LE_READ_BUFFER_SIZE_V2 0x2060
#define HCI_OP_LE_READ_LOCAL_FEATURES 0x2003
#define HCI_OP_LE_READ_NUM_SUPPORTED_ADV_SETS 0x203b
#define HCI_OP_LE_READ_SUPPORTED_STATES 0x201c
#define HCI_OP_LE_PA_CREATE_SYNC 0x2044

#define HCI_EV_CMD_COMPLETE 0x0e
#define HCI_EV_CMD_STATUS 0x0f
#define HCI_EV_LE_META 0x3e
#define HCI_EV_LE_PA_SYNC_ESTABLISHED 0x0e
#define HCI_EV_LE_PER_ADV_REPORT 0x0f
#define HCI_EVT_LE_BIG_INFO_ADV_REPORT 0x22

#define SYNC_HANDLE 0x0042

typedef struct {
	uint8_t b[6];
} __attribute__((packed)) bdaddr_t;

struct hci_command_hdr {
	uint16_t opcode;
	uint8_t plen;
} __attribute__((packed));

struct hci_event_hdr {
	uint8_t evt;
	uint8_t plen;
} __attribute__((packed));

struct hci_ev_cmd_complete {
	uint8_t ncmd;
	uint16_t opcode;
} __attribute__((packed));

struct hci_ev_cmd_status {
	uint8_t status;
	uint8_t ncmd;
	uint16_t opcode;
} __attribute__((packed));

struct hci_ev_le_pa_sync_established {
	uint8_t status;
	uint16_t handle;
	uint8_t sid;
	uint8_t bdaddr_type;
	bdaddr_t bdaddr;
	uint8_t phy;
	uint16_t interval;
	uint8_t clock_accuracy;
} __attribute__((packed));

struct hci_ev_le_per_adv_report {
	uint16_t sync_handle;
	uint8_t tx_power;
	uint8_t rssi;
	uint8_t cte_type;
	uint8_t data_status;
	uint8_t length;
	uint8_t data[];
} __attribute__((packed));

struct hci_evt_le_big_info_adv_report {
	uint16_t sync_handle;
	uint8_t num_bis;
	uint8_t nse;
	uint16_t iso_interval;
	uint8_t bn;
	uint8_t pto;
	uint8_t irc;
	uint16_t max_pdu;
	uint8_t sdu_interval[3];
	uint16_t max_sdu;
	uint8_t phy;
	uint8_t framing;
	uint8_t encryption;
} __attribute__((packed));

struct sockaddr_hci {
	sa_family_t family;
	uint16_t dev;
	uint16_t channel;
};

struct hci_conn_info {
	uint16_t handle;
	bdaddr_t bdaddr;
	uint8_t type;
	uint8_t out;
	uint16_t state;
	uint32_t link_mode;
};

struct hci_conn_list_req {
	uint16_t dev_id;
	uint16_t conn_num;
	struct hci_conn_info conn_info[32];
};

struct sockaddr_iso_bc {
	bdaddr_t bdaddr;
	uint8_t bdaddr_type;
	uint8_t sid;
	uint8_t num_bis;
	uint8_t bis[31];
};

struct sockaddr_iso {
	sa_family_t family;
	bdaddr_t bdaddr;
	uint8_t bdaddr_type;
	struct sockaddr_iso_bc iso_bc[];
};

struct bt_iso_io_qos {
	uint32_t interval;
	uint16_t latency;
	uint16_t sdu;
	uint8_t phys;
	uint8_t rtn;
};

struct bt_iso_bcast_qos {
	uint8_t big;
	uint8_t bis;
	uint8_t sync_factor;
	uint8_t packing;
	uint8_t framing;
	struct bt_iso_io_qos in;
	struct bt_iso_io_qos out;
	uint8_t encryption;
	uint8_t bcode[16];
	uint8_t options;
	uint16_t skip;
	uint16_t sync_timeout;
	uint8_t sync_cte_type;
	uint8_t mse;
	uint16_t timeout;
};

union bt_iso_qos {
	struct bt_iso_bcast_qos bcast;
};

static const bdaddr_t local_addr = {{0x55, 0x44, 0x33, 0x22, 0x11, 0x00}};
static const bdaddr_t remote_addr = {{0x11, 0x22, 0x33, 0x44, 0x55, 0x66}};

static int vhci_fd = -1;
static pthread_mutex_t event_lock = PTHREAD_MUTEX_INITIALIZER;
static volatile int pa_command_seen;

static void say(const char *format, ...)
{
	char buffer[2048];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length <= 0)
		return;
	if ((size_t)length >= sizeof(buffer))
		length = (int)sizeof(buffer) - 1;
	(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static int write_value(const char *path, const char *value)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);
	size_t length = strlen(value);
	ssize_t sent;

	if (fd < 0)
		return -1;
	sent = write(fd, value, length);
	close(fd);
	return sent == (ssize_t)length ? 0 : -1;
}

static void sleep_ms(unsigned int ms)
{
	struct timespec req = {
		.tv_sec = ms / 1000,
		.tv_nsec = (long)(ms % 1000) * 1000000L,
	};

	while (nanosleep(&req, &req) < 0 && errno == EINTR)
		;
}

static int send_event(uint8_t evt, const void *data, size_t length)
{
	uint8_t type = HCI_EVENT_PKT;
	struct hci_event_hdr hdr = {.evt = evt, .plen = (uint8_t)length};
	struct iovec iov[3] = {
		{.iov_base = &type, .iov_len = 1},
		{.iov_base = &hdr, .iov_len = sizeof(hdr)},
		{.iov_base = (void *)data, .iov_len = length},
	};
	ssize_t sent;

	pthread_mutex_lock(&event_lock);
	sent = writev(vhci_fd, iov, 3);
	pthread_mutex_unlock(&event_lock);
	return sent == (ssize_t)(1 + sizeof(hdr) + length) ? 0 : -1;
}

static int send_le_event(uint8_t subevent, const void *data, size_t length)
{
	uint8_t payload[512];

	if (1 + length > sizeof(payload))
		return -1;
	payload[0] = subevent;
	memcpy(payload + 1, data, length);
	return send_event(HCI_EV_LE_META, payload, 1 + length);
}

static int send_cmd_complete(uint16_t opcode, const void *response,
			     size_t length)
{
	uint8_t payload[512];
	struct hci_ev_cmd_complete complete = {
		.ncmd = 1,
		.opcode = opcode,
	};

	if (sizeof(complete) + length > sizeof(payload))
		return -1;
	memcpy(payload, &complete, sizeof(complete));
	memcpy(payload + sizeof(complete), response, length);
	return send_event(HCI_EV_CMD_COMPLETE, payload,
			  sizeof(complete) + length);
}

static int send_cmd_status(uint16_t opcode)
{
	struct hci_ev_cmd_status status = {
		.status = 0,
		.ncmd = 1,
		.opcode = opcode,
	};

	return send_event(HCI_EV_CMD_STATUS, &status, sizeof(status));
}

static void respond_command(const uint8_t *command, ssize_t length)
{
	const struct hci_command_hdr *hdr;
	uint16_t opcode;

	if (length < (ssize_t)sizeof(*hdr))
		return;
	hdr = (const struct hci_command_hdr *)command;
	if ((size_t)hdr->plen + sizeof(*hdr) != (size_t)length) {
		say("VHCI_MALFORMED_CMD len=%zd plen=%u\n", length, hdr->plen);
		return;
	}
	opcode = hdr->opcode;
	say("HCI_CMD opcode=%04x plen=%u\n", opcode, hdr->plen);

	if (opcode == HCI_OP_LE_PA_CREATE_SYNC) {
		if (send_cmd_status(opcode) < 0) {
			say("HCI_WRITE_FAILED stage=pa_status errno=%d\n", errno);
			return;
		}
		__atomic_store_n(&pa_command_seen, 1, __ATOMIC_RELEASE);
		return;
	}

	if (opcode == HCI_OP_READ_BD_ADDR) {
		uint8_t response[7] = {0};

		memcpy(response + 1, local_addr.b, 6);
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_READ_LOCAL_FEATURES) {
		uint8_t response[9] = {0};

		/* LE Supported, and no BR/EDR: an LE-only virtual controller. */
		response[1 + 4] = 0x60;
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_RESET) {
		uint8_t response = 0;

		(void)send_cmd_complete(opcode, &response, 1);
		return;
	}
	if (opcode == HCI_OP_READ_LOCAL_COMMANDS) {
		uint8_t response[65] = {0};

		/* LE Read Buffer Size, version 2 (commands octet 41, bit 5). */
		response[1 + 41] = 0x20;
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_READ_LOCAL_VERSION) {
		uint8_t response[9] = {0};

		response[1] = 0x0c; /* Bluetooth 5.2 */
		response[4] = 0x0c;
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_READ_BUFFER_SIZE) {
		uint8_t response[8] = {0};

		response[1] = 0xfd;
		response[2] = 0x03;
		response[3] = 96;
		response[4] = 10;
		response[6] = 10;
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_LE_READ_BUFFER_SIZE) {
		uint8_t response[4] = {0};

		response[1] = 0xfb;
		response[2] = 0x00;
		response[3] = 10;
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_LE_READ_BUFFER_SIZE_V2) {
		uint8_t response[7] = {0};

		response[1] = 0xfb;
		response[2] = 0x00;
		response[3] = 10;
		response[4] = 251;
		response[5] = 0x00;
		response[6] = 10;
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_LE_READ_LOCAL_FEATURES) {
		uint8_t response[9] = {0};

		/*
		 * Extended and periodic advertising, ISO broadcaster and ISO
		 * sync receiver. This describes an LE Audio-capable controller.
		 */
		response[1 + 1] = 0x30;
		response[1 + 3] = 0xc0;
		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_LE_READ_NUM_SUPPORTED_ADV_SETS) {
		uint8_t response[2] = {0, 1};

		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}
	if (opcode == HCI_OP_LE_READ_SUPPORTED_STATES) {
		uint8_t response[9] = {0};

		(void)send_cmd_complete(opcode, response, sizeof(response));
		return;
	}

	{
		uint8_t response = 0;

		(void)send_cmd_complete(opcode, &response, 1);
	}
}

static void *emulator_thread(void *argument)
{
	uint8_t buffer[2048];

	(void)argument;
	for (;;) {
		ssize_t got = read(vhci_fd, buffer, sizeof(buffer));

		if (got < 0) {
			if (errno == EINTR)
				continue;
			say("VHCI_READ_FAILED errno=%d\n", errno);
			break;
		}
		if (got == 0)
			continue;
		if (buffer[0] == HCI_COMMAND_PKT)
			respond_command(buffer + 1, got - 1);
		else
			say("VHCI_RX type=%02x len=%zd\n", buffer[0], got);
	}
	return NULL;
}

static void setup_trace(void)
{
	static const char *const functions[] = {
		"hci_le_big_info_adv_report_evt",
		"hci_le_per_adv_report_evt",
		"hci_le_pa_sync_established_evt",
		"hci_connect_cfm",
		"iso_connect_cfm",
		"iso_conn_add",
		"iso_conn_ready",
		"iso_conn_put",
		"iso_conn_free",
		"iso_sock_disconn",
		"hci_conn_timeout",
	};
	size_t i;

	(void)mkdir("/sys/kernel/tracing", 0755);
	if (mount("tracefs", "/sys/kernel/tracing", "tracefs", 0, NULL) < 0 &&
	    errno != EBUSY) {
		say("TRACE_MOUNT_FAILED errno=%d\n", errno);
		return;
	}
	if (write_value("/sys/kernel/tracing/tracing_on", "0\n") < 0)
		say("TRACE_DISABLE_FAILED errno=%d\n", errno);
	if (write_value("/sys/kernel/tracing/current_tracer", "function\n") < 0)
		say("TRACE_FUNCTION_FAILED errno=%d\n", errno);
	(void)write_value("/sys/kernel/tracing/trace", "\n");
	for (i = 0; i < sizeof(functions) / sizeof(functions[0]); i++) {
		char line[128];

		snprintf(line, sizeof(line), "%s\n", functions[i]);
		if (write_value("/sys/kernel/tracing/set_ftrace_filter", line) < 0)
			say("TRACE_FILTER_FAILED name=%s errno=%d\n",
			    functions[i], errno);
	}
	if (write_value("/sys/kernel/tracing/tracing_on", "1\n") < 0)
		say("TRACE_ENABLE_FAILED errno=%d\n", errno);
}

static void dump_trace(void)
{
	char buffer[4096];
	ssize_t got;
	int fd;

	(void)write_value("/sys/kernel/tracing/tracing_on", "0\n");
	say("ISO_TRACE_BEGIN\n");
	fd = open("/sys/kernel/tracing/trace", O_RDONLY | O_CLOEXEC);
	if (fd < 0) {
		say("ISO_TRACE_OPEN_FAILED errno=%d\n", errno);
		return;
	}
	while ((got = read(fd, buffer, sizeof(buffer))) > 0)
		(void)write(STDOUT_FILENO, buffer, (size_t)got);
	close(fd);
	say("ISO_TRACE_END\n");
}

static int inject_pa_established(void)
{
	struct hci_ev_le_pa_sync_established event;

	memset(&event, 0, sizeof(event));
	event.status = 0;
	event.handle = SYNC_HANDLE;
	event.sid = 0;
	event.bdaddr_type = 0; /* public */
	event.bdaddr = remote_addr;
	event.phy = 1;
	event.interval = 0x0010;
	event.clock_accuracy = 0;
	if (send_le_event(HCI_EV_LE_PA_SYNC_ESTABLISHED, &event,
			  sizeof(event)) < 0) {
		say("INJECT_PA_FAILED errno=%d\n", errno);
		return -1;
	}
	say("INJECT_PA_SYNC_ESTABLISHED handle=%04x\n", SYNC_HANDLE);
	return 0;
}

static int inject_pa_report(void)
{
	struct hci_ev_le_per_adv_report event;

	memset(&event, 0, sizeof(event));
	event.sync_handle = SYNC_HANDLE;
	event.tx_power = 0;
	event.rssi = 0;
	event.cte_type = 0;
	event.data_status = 0; /* complete */
	event.length = 0;
	if (send_le_event(HCI_EV_LE_PER_ADV_REPORT, &event,
			  sizeof(event)) < 0) {
		say("INJECT_REPORT_FAILED errno=%d\n", errno);
		return -1;
	}
	say("INJECT_PER_ADV_REPORT handle=%04x\n", SYNC_HANDLE);
	return 0;
}

static int inject_big_info(void)
{
	struct hci_evt_le_big_info_adv_report event;

	memset(&event, 0, sizeof(event));
	event.sync_handle = SYNC_HANDLE;
	event.num_bis = 1;
	event.nse = 1;
	event.iso_interval = 1;
	event.bn = 1;
	event.pto = 0;
	event.irc = 1;
	event.max_pdu = 251;
	event.max_sdu = 40;
	event.phy = 1;
	event.framing = 0;
	event.encryption = 0;
	if (send_le_event(HCI_EVT_LE_BIG_INFO_ADV_REPORT, &event,
			  sizeof(event)) < 0) {
		say("INJECT_BIGINFO_FAILED errno=%d\n", errno);
		return -1;
	}
	say("INJECT_BIGINFO handle=%04x\n", SYNC_HANDLE);
	return 0;
}

static void dump_connections(int hci_fd, unsigned int dev_id, const char *tag)
{
	struct hci_conn_list_req request;
	unsigned int i;
	int rc;
	int error;

	memset(&request, 0, sizeof(request));
	request.dev_id = (uint16_t)dev_id;
	request.conn_num = 32;
	errno = 0;
	rc = ioctl(hci_fd, HCIGETCONNLIST, &request);
	error = errno;
	say("CONN_LIST tag=%s rc=%d errno=%d n=%u\n", tag, rc,
	    rc < 0 ? error : 0, request.conn_num);
	if (rc < 0)
		return;
	for (i = 0; i < request.conn_num && i < 32; i++) {
		const struct hci_conn_info *ci = &request.conn_info[i];

		say("CONN_ENTRY tag=%s i=%u handle=%04x type=%02x state=%u "
		    "out=%u addr=%02x:%02x:%02x:%02x:%02x:%02x link_mode=%x\n",
		    tag, i, ci->handle, ci->type, ci->state, ci->out,
		    ci->bdaddr.b[5], ci->bdaddr.b[4], ci->bdaddr.b[3],
		    ci->bdaddr.b[2], ci->bdaddr.b[1], ci->bdaddr.b[0],
		    ci->link_mode);
	}
}

static int enable_iso_socket(void)
{
	static const uint8_t iso_uuid[16] = {
		0x3e, 0xe0, 0xb4, 0xfd, 0xdd, 0xd6, 0x85, 0x98,
		0x6a, 0x49, 0xe0, 0x05, 0x88, 0xf1, 0xba, 0x6f,
	};
	struct {
		uint16_t opcode;
		uint16_t index;
		uint16_t length;
		uint8_t uuid[16];
		uint8_t param[1];
	} __attribute__((packed)) request = {
		.opcode = 0x004a,
		.index = 0xffff,
		.length = 17,
		.param = {1},
	};
	struct sockaddr_hci address = {
		.family = AF_BLUETOOTH,
		.dev = 0xffff,
		.channel = 3,
	};
	uint8_t reply[512];
	struct pollfd pfd;
	int fd;
	int rc;
	ssize_t got;

	memcpy(request.uuid, iso_uuid, sizeof(iso_uuid));
	fd = socket(AF_BLUETOOTH, SOCK_RAW | SOCK_CLOEXEC, BTPROTO_HCI);
	if (fd < 0)
		return -errno;
	if (bind(fd, (struct sockaddr *)&address, sizeof(address)) < 0) {
		rc = -errno;
		close(fd);
		return rc;
	}
	if (write(fd, &request, sizeof(request)) != (ssize_t)sizeof(request)) {
		rc = -errno;
		close(fd);
		return rc;
	}
	pfd.fd = fd;
	pfd.events = POLLIN;
	for (;;) {
		uint16_t event;
		uint16_t length;

		rc = poll(&pfd, 1, 2000);
		if (rc <= 0) {
			close(fd);
			return rc == 0 ? -ETIMEDOUT : -errno;
		}
		got = read(fd, reply, sizeof(reply));
		if (got < 6) {
			rc = got < 0 ? -errno : -EIO;
			close(fd);
			return rc;
		}
		event = (uint16_t)(reply[0] | (reply[1] << 8));
		length = (uint16_t)(reply[4] | (reply[5] << 8));
		say("MGMT_REPLY len=%zd event=%04x payload_len=%u\n", got,
		    event, length);
		if (event == 0x0001 && length >= 3 && got >= 9) {
			uint16_t opcode = (uint16_t)(reply[6] | (reply[7] << 8));

			if (opcode == 0x004a) {
				uint8_t status = reply[8];

				say("MGMT_SET_EXP_FEATURE_ISO status=%u\n",
				    status);
				close(fd);
				return status == 0 ? 0 : -EIO;
			}
		}
	}
}

static void power_off(void)
{
	fflush(stdout);
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

int main(void)
{
	uint8_t command[32];
	struct vhci_vendor_request {
		uint8_t type;
		uint8_t opcode;
	} __attribute__((packed)) vendor_request = {HCI_VENDOR_PKT, 0};
	int hci_fd;
	unsigned int dev_id;
	int rc;
	int listener;
	int child;
	int value;
	pthread_t thread;
	uint8_t address[sizeof(struct sockaddr_iso) + sizeof(struct sockaddr_iso_bc)];
	struct sockaddr_iso *sa = (struct sockaddr_iso *)address;
	struct sockaddr_iso_bc *bc = (struct sockaddr_iso_bc *)
		(address + offsetof(struct sockaddr_iso, iso_bc));
	union bt_iso_qos qos;
	struct pollfd pfd;

	say("ISO_PA_PROBE_BEGIN\n");
	(void)mkdir("/proc", 0755);
	(void)mkdir("/sys", 0755);
	(void)mkdir("/dev", 0755);
	(void)mount("proc", "/proc", "proc", 0, NULL);
	(void)mount("sysfs", "/sys", "sysfs", 0, NULL);
	(void)mount("devtmpfs", "/dev", "devtmpfs", 0, NULL);
	if (access("/dev/vhci", F_OK) < 0)
		(void)mknod("/dev/vhci", S_IFCHR | 0600, makedev(10, 137));

	setup_trace();
	vhci_fd = open("/dev/vhci", O_RDWR | O_CLOEXEC);
	if (vhci_fd < 0) {
		say("VHCI_OPEN_FAILED errno=%d\n", errno);
		power_off();
	}
	if (write(vhci_fd, &vendor_request, sizeof(vendor_request)) !=
	    (ssize_t)sizeof(vendor_request)) {
		say("VHCI_CREATE_WRITE_FAILED errno=%d\n", errno);
		power_off();
	}

	/* hci_vhci asks for a controller Reset once before returning the id. */
	for (;;) {
		ssize_t got = read(vhci_fd, command, sizeof(command));

		if (got < 0 && errno == EINTR)
			continue;
		if (got < 4) {
			say("VHCI_EARLY_READ_FAILED got=%zd errno=%d\n", got,
			    errno);
			power_off();
		}
		if (command[0] == HCI_COMMAND_PKT) {
			uint16_t opcode = (uint16_t)(command[1] |
						    (command[2] << 8));
			uint8_t status = 0;

			say("VHCI_EARLY_CMD opcode=%04x\n", opcode);
			(void)send_cmd_complete(opcode, &status, 1);
			continue;
		}
		if (command[0] == HCI_VENDOR_PKT)
			break;
		say("VHCI_EARLY_UNKNOWN type=%02x\n", command[0]);
	}
	dev_id = (unsigned int)(command[2] | (command[3] << 8));
	say("VHCI_DEV_ID=%u\n", dev_id);
	pthread_mutex_lock(&event_lock);
	rc = pthread_create(&thread, NULL, emulator_thread, NULL);
	pthread_mutex_unlock(&event_lock);
	if (rc != 0) {
		say("EMULATOR_THREAD_FAILED rc=%d\n", rc);
		power_off();
	}

	hci_fd = socket(AF_BLUETOOTH, SOCK_RAW | SOCK_CLOEXEC, BTPROTO_HCI);
	if (hci_fd < 0) {
		say("HCI_SOCKET_FAILED errno=%d\n", errno);
		power_off();
	}
	errno = 0;
	rc = ioctl(hci_fd, HCIDEVUP, dev_id);
	say("HCI_UP rc=%d errno=%d\n", rc, rc < 0 ? errno : 0);
	if (rc < 0 && errno != EALREADY) {
		power_off();
	}
	errno = 0;
	rc = enable_iso_socket();
	say("MGMT_ENABLE_ISO rc=%d errno=%d\n", rc, rc < 0 ? -errno : 0);
	if (rc < 0) {
		power_off();
	}

	listener = socket(AF_BLUETOOTH,
			  SOCK_SEQPACKET | SOCK_NONBLOCK | SOCK_CLOEXEC,
			  BTPROTO_ISO);
	if (listener < 0) {
		say("ISO_SOCKET_FAILED errno=%d\n", errno);
		power_off();
	}
	memset(&address, 0, sizeof(address));
	sa->family = AF_BLUETOOTH;
	sa->bdaddr = local_addr;
	sa->bdaddr_type = BDADDR_LE_PUBLIC;
	bc->bdaddr = remote_addr;
	bc->bdaddr_type = BDADDR_LE_PUBLIC;
	bc->sid = 0;
	bc->num_bis = 1;
	bc->bis[0] = 1;
	errno = 0;
	rc = bind(listener, (struct sockaddr *)address, sizeof(address));
	say("ISO_BIND rc=%d errno=%d addrlen=%zu\n", rc,
	    rc < 0 ? errno : 0, sizeof(address));
	if (rc < 0) {
		power_off();
	}

	value = 1;
	errno = 0;
	rc = setsockopt(listener, SOL_BLUETOOTH, BT_DEFER_SETUP, &value,
			sizeof(value));
	say("ISO_DEFER_SETUP rc=%d errno=%d\n", rc, rc < 0 ? errno : 0);
	if (rc < 0) {
		power_off();
	}
	memset(&qos, 0, sizeof(qos));
	qos.bcast.sync_factor = 1;
	qos.bcast.sync_timeout = 0x07d0;
	qos.bcast.timeout = 0x07d0;
	errno = 0;
	rc = setsockopt(listener, SOL_BLUETOOTH, BT_ISO_QOS, &qos,
			sizeof(qos));
	say("ISO_QOS rc=%d errno=%d size=%zu\n", rc, rc < 0 ? errno : 0,
	    sizeof(qos));
	if (rc < 0) {
		power_off();
	}
	errno = 0;
	rc = listen(listener, 4);
	say("ISO_LISTEN rc=%d errno=%d\n", rc, rc < 0 ? errno : 0);
	if (rc < 0) {
		power_off();
	}

	for (int i = 0; i < 500; i++) {
		if (__atomic_load_n(&pa_command_seen, __ATOMIC_ACQUIRE))
			break;
		sleep_ms(10);
	}
	if (!__atomic_load_n(&pa_command_seen, __ATOMIC_ACQUIRE)) {
		say("PROBE_RESULT=NO_PA_COMMAND\n");
		dump_trace();
		power_off();
	}
	say("PA_COMMAND_SEEN\n");
	sleep_ms(100);

	if (inject_pa_established() < 0) {
		say("PROBE_RESULT=FAIL_INJECT_PA\n");
		dump_trace();
		power_off();
	}
	sleep_ms(200);
	dump_connections(hci_fd, dev_id, "after_pa_established");
	/* No complete periodic-advertising report has set HCI_CONN_PA_SYNC. */
	if (inject_big_info() < 0) {
		say("PROBE_RESULT=FAIL_INJECT_BIGINFO\n");
		dump_trace();
		power_off();
	}
	sleep_ms(200);
	dump_connections(hci_fd, dev_id, "after_first_biginfo");
	if (inject_pa_report() < 0) {
		say("PROBE_RESULT=FAIL_INJECT_REPORT\n");
		dump_trace();
		power_off();
	}
	pfd.fd = listener;
	pfd.events = POLLIN;
	errno = 0;
	rc = poll(&pfd, 1, 3000);
	say("CHILD_POLL rc=%d revents=%x errno=%d\n", rc, pfd.revents,
	    rc < 0 ? errno : 0);
	if (rc <= 0) {
		say("PROBE_RESULT=NO_CHILD\n");
		dump_trace();
		power_off();
	}
	errno = 0;
	child = accept4(listener, NULL, NULL, SOCK_CLOEXEC | SOCK_NONBLOCK);
	say("CHILD_ACCEPT fd=%d errno=%d\n", child, child < 0 ? errno : 0);
	if (child < 0) {
		say("PROBE_RESULT=FAIL_ACCEPT\n");
		dump_trace();
		power_off();
	}
	sleep_ms(100);
	say("CHILD_REFERENCE_READY\n");
	dump_connections(hci_fd, dev_id, "after_report_and_accept");
	errno = 0;
	rc = close(child);
	say("CLOSE_CHILD rc=%d errno=%d\n", rc, rc < 0 ? errno : 0);
	errno = 0;
	rc = close(listener);
	say("CLOSE_LISTENER rc=%d errno=%d\n", rc, rc < 0 ? errno : 0);

	say("WAIT_AFTER_CLOSE\n");
	sleep_ms(1500);
	say("WAIT_RETURNED\n");
	dump_connections(hci_fd, dev_id, "after_close_1500ms");
	dump_trace();
	say("PROBE_RESULT=COMPLETED\n");
	say("ISO_PA_PROBE_END\n");
	power_off();
	return 0;
}
