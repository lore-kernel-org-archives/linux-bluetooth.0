Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728462;
	b=mRoahvAYW9SBMZpRB94A+oyoEwbIqBF8Moxb63NbKy7Ke6RiUO8DZLdySsJ0fYQE3IWV
	 xBuU1tsGmUomX2WC1MjApKs4f1mZG9cF5gYuiFv8E/jXSEM/wIOHZ97Lx9/ensXytRxaP
	 /kdnHELrCFF+u5KpamxK84+W5FBTlyQEVYrSpWNB0ldA0cpq2bxxDBvF0fc5xYNJsP5lf
	 J3vadhiK6Y//ieF157puorQm9M1vxYMBeGMMLj+iy+bgVQOpprsfEPejt4Xx1cPAfg0vO
	 cA9h+91aC3WDQn+kzF7I9DMlH3QWfEdU6C39h4yt5/vv0efYp89beQwQSTYX8vZGJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID:
	 In-Reply-To:References;
	bh=gUAgtIovzCml6aQCcvRtjqIUnd3+f+m4I/3nz4puaBY=;
	b=ilMxdfUkiTn3EchKG5WvCNFQyI7bAFXZ0uQg9zjO4kIQHM/6wlFYw4AgeVMFu3bw7RT6
	 4dh/mZKoDUnI6rAAo8s5xVeIDV33mIqnzY7W+0DikYhue6WK+YO4WHmci0giwto379JYf
	 Lw4XGbAYgNC9NOXYfbsrkMpOYcvPEoNLi2s+3dwh/JzoQrKVdsVqhPmQzlwIKrx3xdPM3
	 npjZB4LCXlFHNqzjbteVtky4h8B4fVyhWEvsDcNWkwKR17TWpblVPZBxNlAXykFXS826x
	 0QwHmYynWbiKuAzFhXLScuU9RWv4XdY/u1qGqhP2qgO6Ty3BjHoOuOvqMnPcrGPSJgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00kdPw3C;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0713606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 11:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0713606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00kdPw3C
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so853215a12.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 03:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728461; x=1797333261; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:content-transfer-encoding
         :content-type:mime-version:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gUAgtIovzCml6aQCcvRtjqIUnd3+f+m4I/3nz4puaBY=;
        b=00kdPw3CN9XooUWR15bYwvh59UAt8ISC25L7+5X0jJ7pJ6lMfNceI4o/qYTGlosXqk
         Rwb89GZiMcNsK2AvcOmg1aMehN9ZLiYdLQz/rDFIIxamEHEshincR1OmyJJF2P/r+7wU
         zpmaGTNv5UHALO7c7yvCmBRiceXND7jHIDmGIRDMzxG840NB9Xir9C4eGnZZZNclA5Hp
         KSz4+BFX7Ou7RWGiwp3ndjQsp5I7DiKKf18JYxPo4/LpMM/DotcOKAm6XL23+VUkVDbN
         Ybby1wVFOk/4bFLHK5NcSP3KjWJhfGUeOV7jbb2OIoqDF4yyh76rYw7sz84nNT9y2W9O
         gLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728461; x=1797333261;
        h=references:in-reply-to:message-id:date:content-transfer-encoding
         :content-type:mime-version:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUAgtIovzCml6aQCcvRtjqIUnd3+f+m4I/3nz4puaBY=;
        b=qyObBdsYeZ8zaCs4MIGtiIxooyuZFpFHTIIvbjqdfADzRq7f3bZ0OhmRRVW4k1QTPR
         2Y+QI4mYDtbgtHSyHnZuAOukR6P/FELVqJMNqirFqof8ttKmKSj5QmuzaYsqgncP//9a
         vMcZEGVXvSGuCstknlmIjhistZdUzKG6Bp/n31xh9DRaG8JzFpBeFHYIBkkkHX9TOf7A
         ZPfUyA7GCr6tHdWpR8qYVLJoRqcnlWOo94n+LJrdFIUraoLYzywJ1ghpLFcEo09xa7cO
         pzHVsTdjaYbUGR1FJ2/b+rtWD18B+Phmby3OqopMIcbIWlRTc/ln5Uv5+ljVpIS6CX2e
         ru5Q==
X-Gm-Message-State: APuU4Z/IEaCvEDIghQS7TdGZ6T0PIj/dCkmfcxQxPgsc70zBtdVgoRkK
	BqDHgtj33NVcZ9bsyyK7M9AFJd1qoH7ArMjrnIT/ibIcaOYNbL+lqYQhSHbYU52XcUw=
X-Gm-Gg: AZFdTZdLMzBmv0GxY8OQUKVrxhSCpjHVeduBI2r8HE0a9wu2V/SpJGIuVSdjvZsWJRv
	q01rLDJYzeJHU6KhksThA5CHsLmaE2JTz7xrg5UqnI+aNbjuS00eyMVJtZHIm6pH7tN8arPVL8A
	p/d0FUWUcXhj0V44ClLh4d50KONHHF/CC1c3vpXDkmOsvmQc2Do0jO02W+xhv9qPme8nwgg2Il8
	x+e6TEgkgfonvDzuxvf4mxtCauyfTQ+gWsDQl4UdXkg+F+JWgeBSXe6CTFqQpPkQf+5aC7LkmNk
	9HMYb+5BRUUN1N9wmvw53egSaK3TpSA6XkM7ae4+l2btFCCpyVfe0faELX95ufdfMsTU4rjcox2
	qL50Y+514Q5hrE+W/1+x8t4+vpYfmkmUYJfq8zlk7IxY7kUkMqd8TZj6ZhHzhqg7EM/FLvn5z3r
	791Y4lJdWa1XmUhXLrjMmrObigNehYb/jz0jfGe2IJSNXwKR2XPQTAggJdIG9iWmDSKjVOVTg9S
	u8pXJvyG3+npT0McoTmYTG/njVRgjhmSN5VFhLNO38cn6Lctg8Z1RZZk5jigwBcrGH4E7Iln6s8
	Hcru9ICYyi4Y1buQWjf+wWTsNWbBZMDJWpZnEwUXxqfYDlI=
X-Received: by 2002:a05:6a21:6b85:b0:3e2:1218:3ea8 with SMTP id adf61e73a8af0-415612454d0mr13745417637.14.1796728460960;
        Tue, 08 Dec 2026 03:14:20 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461206sm6840547a12.2.2026.12.08.03.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:20 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] Bluetooth: RFCOMM: release session socket outside lock
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Tue, 08 Dec 2026 19:14:13 +0800
Message-ID: <179672845319.23200.14156570518195673604@gmail.com>
In-Reply-To: <179672844189.23200.4751312134696814796@gmail.com>
References: <179672844189.23200.4751312134696814796@gmail.com>

Hi,

As mentioned in the patch email, I am sending the reproducer source
separately so the patch message stays concise.

The harness implements an H4 controller in user space over a PTY and
drives HCI authentication, RFCOMM TTY setup, and UART teardown. The target
ordering depends on internal HCI reference release and kernel scheduling,
which user space cannot wait on directly. I therefore use a delay between
sending the HCI authentication request and beginning UART close. The test
also changes the PTY line discipline to N_TTY and temporarily lowers
krfcommd's priority to improve the chance of the teardown interleaving.
There is no kernel-side gate in this reproducer. It must be run only in a
disposable QEMU guest: it loads kernel modules, needs root, and powers off
the guest when finished.

To run it, compile the source for the guest architecture, for example with
`gcc -O2 -Wall -Wextra -o init rfcomm-reproducer.c`. Place the binary at
/init in an initramfs with /dev/console, /dev/ttyS1, and matching serdev.ko,
hci_uart.ko, and rfcomm.ko under /modules. The program loads the modules.

Boot a disposable x86_64 QEMU guest with the matching kernel and initramfs.
For example:

qemu-system-x86_64 -machine pc -cpu qemu64 -m 1024 -smp 1 -display none -serial stdio -monitor none -no-reboot -kernel bzImage -initrd initramfs.cpio -append 'console=ttyS0,115200n8 earlycon=uart,io,0x3f8,115200 loglevel=8 ignore_loglevel panic=-1 -- auth_ms=180'

To change the delay, replace auth_ms=180 after the -- separator, for example
with auth_ms=125. If omitted or invalid, or if the value is above 1000, the
program uses the 180 ms default. The delay begins after the HCI authentication
request is sent and ends when the program starts closing the HCI-UART line
discipline.

The 180 ms delay was selected on my local QEMU/host, not as a portable
constant. The target lockdep warning was reproduced in 4/8 unpatched
baseline runs. With the final patch and auth_ms=180, no target lockdep
warning was seen in 20 runs, including 18 additional runs. The timing may
vary with the host, QEMU, and scheduling, so the delay may need to be
retuned on another machine.

The reproducer source follows.

----- BEGIN reproducer source -----
#define _GNU_SOURCE
#include <errno.h>
#include <dirent.h>
#include <fcntl.h>
#include <linux/tty.h>
#include <poll.h>
#include <signal.h>
#include <sched.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/resource.h>
#include <sys/reboot.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <termios.h>
#include <time.h>
#include <unistd.h>

#ifndef AF_BLUETOOTH
#define AF_BLUETOOTH 31
#endif
#define BTPROTO_HCI 1
#define BTPROTO_RFCOMM 3
#define HCI_DEV_NONE 0xffff
#define HCI_CHANNEL_CONTROL 3
#define N_HCI 15
#define HCIUARTSETPROTO _IOW('U', 200, int)
#define HCIUARTGETDEVICE _IOR('U', 202, int)
#define HCIUARTSETFLAGS _IOW('U', 203, int)
#define HCI_UART_H4 0
#define HCI_UART_RESET_ON_INIT 1
#define RFCOMMCREATEDEV _IOW('R', 200, int)
#define RFCOMMRELEASEDEV _IOW('R', 201, int)
#define MGMT_OP_SET_POWERED 0x0005
#define MGMT_EV_CMD_COMPLETE 0x0001
#define MGMT_EV_CMD_STATUS 0x0002
#define MGMT_EV_DEVICE_DISCONNECTED 0x000c
#define HCI_COMMAND_PKT 0x01
#define HCI_EVENT_PKT 0x04
#define HCI_EV_CMD_COMPLETE 0x0e
#define HCI_EV_CMD_STATUS 0x0f
#define HCI_EV_CONN_COMPLETE 0x03
#define HCI_EV_DISCONN_COMPLETE 0x05
#define HCI_EV_AUTH_COMPLETE 0x06
#define HCI_EV_REMOTE_NAME 0x07
#define HCI_EV_ENCRYPT_CHANGE 0x08
#define HCI_EV_REMOTE_FEATURES 0x0b
#define HCI_EV_REMOTE_EXT_FEATURES 0x23
#define HCI_OP_AUTH_REQUESTED 0x0411
#define HCI_CHANNEL_RAW 0
#define HCI_OP_SET_CONN_ENCRYPT 0x0413
#define HCI_OP_READ_REMOTE_EXT_FEATURES 0x041c
#define HCI_OP_READ_ENC_KEY_SIZE 0x1408
#define HCI_MAX_NAME_LENGTH 248
#define HCI_OP_FAIL_INIT 0x1002
#define HCI_OP_WRITE_LOCAL_NAME 0x0c13
#define HCI_OP_CREATE_CONN 0x0405

struct sockaddr_hci { sa_family_t family; uint16_t dev, channel; };
struct mgmt_hdr { uint16_t opcode, index, len; } __attribute__((packed));
struct mgmt_complete { uint16_t opcode; uint8_t status, data[]; } __attribute__((packed));
struct rfcomm_dev_req { int16_t dev_id; uint32_t flags; uint8_t src[6], dst[6], channel; };
struct hci_emulator {
	int master_fd;
	int notify_fd;
	int control_fd;
	volatile sig_atomic_t stop;
	unsigned failures;
};

static int write_all(int fd, const uint8_t *data, size_t len)
{
	while (len) {
		ssize_t n = write(fd, data, len);
		if (n < 0 && errno == EINTR)
			continue;
		if (n < 0 && (errno == EAGAIN || errno == EWOULDBLOCK)) {
			struct pollfd pfd = { .fd = fd, .events = POLLOUT };
			poll(&pfd, 1, 1000);
			continue;
		}
		if (n <= 0)
			return -1;
		data += n;
		len -= n;
	}
	return 0;
}

static int command_complete(struct hci_emulator *emu, uint16_t opcode, uint8_t status)
{
	uint8_t packet[260] = { HCI_EVENT_PKT, HCI_EV_CMD_COMPLETE };
	uint8_t *ret = packet + 6;
	size_t len = 1;
	ret[0] = status;
	if (opcode == HCI_OP_FAIL_INIT)
		len = 65;
	if (opcode == 0x1001)
		len = 9;
	if (!status) switch (opcode) {
	case 0x1001: ret[1] = ret[4] = 0x0a; break;
	case 0x1002: break;
	case 0x1003: len = 9; break;
	case 0x1004: len = 11; break;
	case 0x1005: len = 8; ret[1] = 0xfb; ret[2] = 3; ret[4] = 4; break;
	case 0x1009: len = 7; ret[1] = 0x11; ret[2] = 0x22; ret[3] = 0x33;
		ret[4] = 0x44; ret[5] = 0x55; ret[6] = 0x66; break;
	case 0x0c14: len = 249; break;
	case 0x0c23: len = 4; break;
	case 0x0c38: len = 2; ret[1] = 1; break;
	case 0x0c39: len = 5; ret[1] = 1; ret[2] = 0x33;
		ret[3] = 0x8b; ret[4] = 0x9e; break;
	case 0x041b: len = 9; break;
	case 0x0419: len = 6; ret[1] = 6; ret[2] = 0x0f;
		ret[3] = 0x00; ret[4] = 0x01; ret[5] = 0x00; break;
	case HCI_OP_READ_ENC_KEY_SIZE:
		len = 4; ret[1] = 0x40; ret[3] = 16; break;
	case 0x2002: len = 4; ret[1] = 0x1b; ret[3] = 1; break;
	case 0x2003: case 0x201c: len = 9; break;
	}
	packet[2] = 3 + len; packet[3] = 1;
	packet[4] = opcode; packet[5] = opcode >> 8;
	int err = write_all(emu->master_fd, packet, 6 + len);
	printf("HCI completion 0x%04x len=%zu write=%d errno=%d\n",
	       opcode, len, err, errno);
	return err;
}

static int command_status(struct hci_emulator *emu, uint16_t opcode, uint8_t status)
{
	uint8_t event[] = {
		HCI_EVENT_PKT, HCI_EV_CMD_STATUS, 4, status, 1,
		opcode & 0xff, opcode >> 8,
	};

	return write_all(emu->master_fd, event, sizeof(event));
}

static int connection_complete(struct hci_emulator *emu)
{
	uint8_t packet[] = {
		HCI_EVENT_PKT, HCI_EV_CONN_COMPLETE, 11, 0,
		0x40, 0x00,
		0x66, 0x55, 0x44, 0x33, 0x22, 0x11,
		0x01, 0x00,
	};

	puts("Sending successful ACL Connection Complete");
	return write_all(emu->master_fd, packet, sizeof(packet));
}

static int remote_features_complete(struct hci_emulator *emu)
{
	uint8_t packet[] = {
		HCI_EVENT_PKT, HCI_EV_REMOTE_FEATURES, 11, 0,
		0x40, 0x00,
		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	};

	puts("Sending Remote Features Complete");
	return write_all(emu->master_fd, packet, sizeof(packet));
}

static int remote_ext_features_complete(struct hci_emulator *emu)
{
	uint8_t packet[] = {
		HCI_EVENT_PKT, HCI_EV_REMOTE_EXT_FEATURES, 13, 0,
		0x40, 0x00, 1, 1,
		0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	};

	puts("Sending Remote Extended Features page 1");
	return write_all(emu->master_fd, packet, sizeof(packet));
}

static int auth_complete(struct hci_emulator *emu)
{
	uint8_t packet[] = {
		HCI_EVENT_PKT, HCI_EV_AUTH_COMPLETE, 3, 0,
		0x40, 0x00,
	};

	puts("Sending Authentication Complete");
	return write_all(emu->master_fd, packet, sizeof(packet));
}

static int encrypt_change(struct hci_emulator *emu)
{
	uint8_t packet[] = {
		HCI_EVENT_PKT, HCI_EV_ENCRYPT_CHANGE, 4, 0,
		0x40, 0x00, 0x01,
	};

	puts("Sending Encryption Change");
	return write_all(emu->master_fd, packet, sizeof(packet));
}

static int send_disconnection_complete(struct hci_emulator *emu)
{
	uint8_t packet[] = {
		HCI_EVENT_PKT, HCI_EV_DISCONN_COMPLETE, 4, 0,
		0x40, 0x00, 0x13,
	};

	puts("Sending successful Disconnection Complete");
	return write_all(emu->master_fd, packet, sizeof(packet));
}

static int notify_connection_ready(struct hci_emulator *emu)
{
	uint8_t notify = 1;

	if (emu->notify_fd >= 0)
		write_all(emu->notify_fd, &notify, sizeof(notify));
	return 0;
}

static int notify_teardown(struct hci_emulator *emu)
{
	uint8_t notify = 1;

	puts("Preparing concurrent HCI and RFCOMM teardown");
	if (emu->notify_fd >= 0)
		write_all(emu->notify_fd, &notify, sizeof(notify));
	usleep(100000);
	puts("Leaving HCI teardown to the UART close path");
	return 0;
}

static int remote_name_complete(struct hci_emulator *emu)
{
	uint8_t packet[3 + 1 + 6 + HCI_MAX_NAME_LENGTH] = {
		HCI_EVENT_PKT, HCI_EV_REMOTE_NAME,
		1 + 6 + HCI_MAX_NAME_LENGTH, 0,
		0,
		0x66, 0x55, 0x44, 0x33, 0x22, 0x11,
	};

	memcpy(packet + 10, "rfcomm-peer", 11);
	puts("Sending Remote Name Request Complete");
	return write_all(emu->master_fd, packet, sizeof(packet));
}

static void handle_command(struct hci_emulator *emu, uint16_t opcode)
{
	uint8_t status = 0;
	printf("HCI command 0x%04x\n", opcode);
	if (opcode == HCI_OP_FAIL_INIT && emu->failures++ == 1) {
		status = 0x0c;
		puts("Failing first init command to exercise hci_dev_open_sync cleanup");
	}
	if (opcode == HCI_OP_CREATE_CONN) {
		command_status(emu, opcode, 0);
		usleep(200000);
		connection_complete(emu);
	} else if (opcode == 0x0406) {
		command_status(emu, opcode, 0);
		usleep(50000);
		send_disconnection_complete(emu);
	} else if (opcode == 0x041b) {
		command_status(emu, opcode, status);
		usleep(50000);
		remote_features_complete(emu);
	} else if (opcode == HCI_OP_READ_REMOTE_EXT_FEATURES) {
		command_status(emu, opcode, status);
		usleep(50000);
		remote_ext_features_complete(emu);
	} else if (opcode == 0x0419) {
		command_status(emu, opcode, status);
		usleep(50000);
		remote_name_complete(emu);
		usleep(100000);
		notify_connection_ready(emu);
	} else if (opcode == HCI_OP_AUTH_REQUESTED) {
		command_status(emu, opcode, status);
		usleep(50000);
		auth_complete(emu);
	} else if (opcode == HCI_OP_SET_CONN_ENCRYPT) {
		command_status(emu, opcode, status);
		usleep(50000);
		encrypt_change(emu);
	} else if (opcode == HCI_OP_READ_ENC_KEY_SIZE) {
		command_complete(emu, opcode, status);
		usleep(50000);
		notify_teardown(emu);
	} else {
		command_complete(emu, opcode, status);
	}
}

static void *hci_emulator_thread(void *arg)
{
	struct hci_emulator *emu = arg;
	uint8_t buf[4096];
	size_t used = 0;
	while (!emu->stop) {
		struct pollfd pfd = { .fd = emu->master_fd, .events = POLLIN };
		if (poll(&pfd, 1, 100) <= 0)
			continue;
		ssize_t n = read(emu->master_fd, buf + used, sizeof(buf) - used);
		if (n < 0) {
			if (errno == EINTR || errno == EAGAIN || errno == EIO) continue;
			break;
		}
		used += n;
		while (used) {
			size_t header_len, frame_len;

			switch (buf[0]) {
			case HCI_COMMAND_PKT:
				header_len = 4;
				if (used < header_len)
					goto next_packet;
				frame_len = header_len + buf[3];
				break;
			case 0x02:
				header_len = 5;
				if (used < header_len)
					goto next_packet;
				frame_len = header_len + buf[3] + ((size_t)buf[4] << 8);
				break;
			case 0x03:
				header_len = 4;
				if (used < header_len)
					goto next_packet;
				frame_len = header_len + buf[3];
				break;
			case 0x05:
				header_len = 5;
				if (used < header_len)
					goto next_packet;
				frame_len = header_len + buf[3] +
					    ((size_t)(buf[4] & 0x3f) << 8);
				break;
			default:
				memmove(buf, buf + 1, --used);
				continue;
			}

			if (used < frame_len)
				goto next_packet;
			if (buf[0] == HCI_COMMAND_PKT) {
				uint16_t op = buf[1] | (uint16_t)buf[2] << 8;
				handle_command(emu, op);
			}
			used -= frame_len;
			memmove(buf, buf + frame_len, used);
		}
	next_packet:
		if (used == sizeof(buf)) used = 0;
	}
	return NULL;
}

static int load_module(const char *path)
{
	int fd = open(path, O_RDONLY);
	if (fd < 0) { perror(path); return -1; }
	int ret = syscall(SYS_finit_module, fd, "", 0);
	int saved_errno = errno;
	close(fd);
	if (ret < 0 && saved_errno != EEXIST) {
		errno = saved_errno;
		perror("finit_module");
		return -1;
	}
	return 0;
}

static void close_hci_uart(int fd)
{
	int ldisc = 0;

	if (ioctl(fd, TIOCSETD, &ldisc) < 0)
		perror("switch HCI-UART to N_TTY");
	else
		puts("HCI-UART line discipline detached");
	close(fd);
}

static pid_t find_krfcommd(void)
{
	DIR *proc_dir = opendir("/proc");
	struct dirent *entry;

	if (!proc_dir)
		return -1;

	while ((entry = readdir(proc_dir))) {
		char comm_path[64];
		char comm[32];
		char *end;
		long pid;
		FILE *comm_file;

		pid = strtol(entry->d_name, &end, 10);
		if (*entry->d_name == '\0' || *end != '\0' || pid <= 0)
			continue;

		snprintf(comm_path, sizeof(comm_path), "/proc/%s/comm", entry->d_name);
		comm_file = fopen(comm_path, "r");
		if (!comm_file)
			continue;
		if (fgets(comm, sizeof(comm), comm_file)) {
			comm[strcspn(comm, "\n")] = '\0';
			fclose(comm_file);
			if (!strcmp(comm, "krfcommd")) {
				closedir(proc_dir);
				return (pid_t)pid;
			}
		} else {
			fclose(comm_file);
		}
	}

	closedir(proc_dir);
	return -1;
}

static int wait_for_task_state(pid_t pid, char expected)
{
	char path[64];
	int attempt;

	snprintf(path, sizeof(path), "/proc/%d/status", pid);
	for (attempt = 0; attempt < 300; attempt++) {
		FILE *status_file = fopen(path, "r");
		char line[128];

		if (!status_file)
			return -1;
		while (fgets(line, sizeof(line), status_file)) {
			char state;

			if (sscanf(line, "State:\t%c", &state) == 1 &&
			    (state == expected ||
			     (expected == 'T' && state == 't'))) {
				fclose(status_file);
				return 0;
			}
		}
		fclose(status_file);
		usleep(10000);
	}
	errno = ETIMEDOUT;
	return -1;
}

/* Set with init args after --: auth_ms=<ms>; default is 180 ms. */
static unsigned int get_auth_delay_ms(int argc, char **argv)
{
	int i;

	for (i = 1; i < argc; i++) {
		char *end;
		unsigned long value;

		if (strncmp(argv[i], "auth_ms=", 8))
			continue;
		value = strtoul(argv[i] + 8, &end, 10);
		if (*end || value > 1000)
			return 180;
		return value;
	}
	return 180;
}
static int open_hci_uart(struct hci_emulator *emu, int *slave_out, int *dev_id)
{
	struct termios tio;
	int master = posix_openpt(O_RDWR | O_NOCTTY | O_NONBLOCK);
	if (master < 0 || grantpt(master) || unlockpt(master)) return -1;
	char *name = ptsname(master);
	if (!name) return -1;
	int slave = open(name, O_RDWR | O_NOCTTY | O_NONBLOCK);
	if (slave < 0 || tcgetattr(slave, &tio)) return -1;
	cfmakeraw(&tio);
	int ldisc = N_HCI, proto = HCI_UART_H4;
	if (tcsetattr(slave, TCSANOW, &tio) || ioctl(slave, TIOCSETD, &ldisc) ||
	    ioctl(slave, HCIUARTSETFLAGS, 1 << HCI_UART_RESET_ON_INIT) ||
	    ioctl(slave, HCIUARTSETPROTO, proto)) {
		perror("configure HCI-UART H4");
		return -1;
	}
	*dev_id = ioctl(slave, HCIUARTGETDEVICE, 0);
	if (*dev_id < 0) { perror("HCIUARTGETDEVICE"); return -1; }
	emu->master_fd = master;
	*slave_out = slave;
	printf("Registered HCI-UART hci%d on %s\n", *dev_id, name);
	return 0;
}

static int open_mgmt_socket(void)
{
	struct sockaddr_hci addr = { AF_BLUETOOTH, HCI_DEV_NONE, HCI_CHANNEL_CONTROL };
	int fd = socket(AF_BLUETOOTH, SOCK_RAW | SOCK_CLOEXEC, BTPROTO_HCI);
	if (fd < 0) { perror("socket HCI control"); return -1; }
	if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
		perror("bind HCI control");
		close(fd);
		return -1;
	}
	return fd;
}

static int request_authentication(int dev_id)
{
	struct sockaddr_hci addr = {
		.family = AF_BLUETOOTH,
		.dev = dev_id,
		.channel = HCI_CHANNEL_RAW,
	};
	uint8_t command[] = {
		HCI_COMMAND_PKT,
		HCI_OP_AUTH_REQUESTED & 0xff,
		HCI_OP_AUTH_REQUESTED >> 8,
		2, 0x40, 0x00,
	};
	int fd = socket(AF_BLUETOOTH, SOCK_RAW | SOCK_CLOEXEC, BTPROTO_HCI);

	if (fd < 0)
		return -1;
	if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
		close(fd);
		return -1;
	}
	if (write_all(fd, command, sizeof(command)) < 0) {
		close(fd);
		return -1;
	}
	close(fd);
	return 0;
}

static int set_powered(int fd, int dev_id, uint8_t powered, uint8_t *status)
{
	struct {
		struct mgmt_hdr hdr;
		uint8_t powered;
		} __attribute__((packed)) req = {
		.hdr = { MGMT_OP_SET_POWERED, dev_id, 1 }, .powered = powered,
	};
	for (;;) {
		uint8_t stale[512];
		ssize_t n = recv(fd, stale, sizeof(stale), MSG_DONTWAIT);
		if (n >= 0)
			continue;
		if (errno == EINTR)
			continue;
		if (errno == EAGAIN || errno == EWOULDBLOCK)
			break;
		perror("drain HCI management events");
		return -1;
	}
	ssize_t sent = send(fd, &req, sizeof(req), 0);
	if (sent < 0) {
		perror("send SET_POWERED");
		return -1;
	}
	printf("SET_POWERED(%u) accepted (send returned %zd)\n", powered, sent);
	time_t deadline = time(NULL) + 15;
	while (time(NULL) <= deadline) {
		struct pollfd pfd = { .fd = fd, .events = POLLIN };
		uint8_t buf[512];
		if (poll(&pfd, 1, 1000) <= 0) continue;
		ssize_t n = recv(fd, buf, sizeof(buf), 0);
		if (n < (ssize_t)(sizeof(struct mgmt_hdr) + sizeof(struct mgmt_complete)))
			continue;
		struct mgmt_hdr *hdr = (void *)buf;
		struct mgmt_complete *ev = (void *)(buf + sizeof(*hdr));
		if (hdr->index != dev_id ||
		    (hdr->opcode != MGMT_EV_CMD_COMPLETE && hdr->opcode != MGMT_EV_CMD_STATUS) ||
		    ev->opcode != MGMT_OP_SET_POWERED)
			continue;
		printf("MGMT event 0x%04x status 0x%02x\\n", hdr->opcode,
		       ev->status);
		if (hdr->opcode == MGMT_EV_CMD_STATUS && ev->status == 0)
			continue;
		*status = ev->status;
		return 0;
	}
	fputs("timed out waiting for powered event\n", stderr);
	return -1;
}

static void exercise_rfcomm(int hci_slave, int dev_id, int notify_fd,
				   struct hci_emulator *emu, pid_t *emulator_pid,
				   int argc, char **argv)
{
	struct rfcomm_dev_req req = {
		.dev_id = -1, .flags = 0,
		.dst = { 0x66, 0x55, 0x44, 0x33, 0x22, 0x11 }, .channel = 1,
	};
	pid_t rfcomm_pid = find_krfcommd();
	if (rfcomm_pid > 0 && setpriority(PRIO_PROCESS, rfcomm_pid, 19) < 0)
		perror("lower krfcommd priority before RFCOMM setup");
	else
		printf("krfcommd pid=%d lowered before RFCOMM setup\n", rfcomm_pid);
	int ctl = socket(AF_BLUETOOTH, SOCK_RAW | SOCK_CLOEXEC, BTPROTO_RFCOMM);
	if (ctl < 0) { perror("socket RFCOMM control"); return; }
	int id = ioctl(ctl, RFCOMMCREATEDEV, &req);
	if (id < 0) { perror("RFCOMMCREATEDEV"); close(ctl); return; }
	char path[64];
	snprintf(path, sizeof(path), "/dev/rfcomm%d", id);
	int tty = open(path, O_RDWR | O_NOCTTY | O_NONBLOCK);
	if (tty < 0) perror("open RFCOMM TTY");
	else printf("Opened %s with a pending outgoing connection\n", path);
	int serial = open("/dev/ttyS1", O_RDWR | O_NOCTTY | O_NONBLOCK);
	if (serial >= 0) {
		struct termios tio;
		if (!tcgetattr(serial, &tio)) {
			cfsetispeed(&tio, B9600);
			cfsetospeed(&tio, B9600);
			if (tcsetattr(serial, TCSANOW, &tio) < 0)
				perror("change UART termios");
		}
		close(serial);
	} else {
		perror("open /dev/ttyS1 for uart_set_termios");
	}
	struct pollfd pfd = { .fd = notify_fd, .events = POLLIN };
	if (poll(&pfd, 1, 1000) <= 0) {
		puts("Timed out waiting for ACL connection-ready event");
		return;
	}
	uint8_t notify;
	if (read(notify_fd, &notify, sizeof(notify)) != sizeof(notify))
		return;
	if (request_authentication(dev_id) < 0) {
		perror("request HCI authentication");
		return;
	}
	unsigned int auth_delay_ms = get_auth_delay_ms(argc, argv);
	printf("Auth-to-UART-close delay: %u ms\n", auth_delay_ms);
	usleep(auth_delay_ms * 1000);
	puts("Unregistering HCI with RFCOMM cleanup deferred");
	close_hci_uart(hci_slave);
	if (rfcomm_pid > 0 && setpriority(PRIO_PROCESS, rfcomm_pid, -10) < 0)
		perror("restore krfcommd priority");
	else if (rfcomm_pid > 0)
		puts("krfcommd priority restored");
	if (*emulator_pid > 0) {
		kill(*emulator_pid, SIGTERM);
		waitpid(*emulator_pid, NULL, 0);
		*emulator_pid = -1;
	}
	if (emu->master_fd >= 0) {
		close(emu->master_fd);
		emu->master_fd = -1;
	}
	if (tty >= 0)
		close(tty);
	req.dev_id = id;
	if (ioctl(ctl, RFCOMMRELEASEDEV, &req) < 0)
		perror("RFCOMMRELEASEDEV");
	usleep(500000);
	close(ctl);
	usleep(500000);
	if (kill(rfcomm_pid, SIGCONT) < 0)
		perror("resume krfcommd");
	else
		puts("RFCOMM cleanup resumed after HCI unregister");
	sleep(5);
}
int main(int argc, char **argv)
{
	struct hci_emulator emu = {
		.master_fd = -1, .notify_fd = -1, .control_fd = -1,
	};
	uint8_t status;
	pid_t emulator_pid = -1;
	int slave = -1, dev_id, mgmt = -1;
	int notify_pipe[2] = { -1, -1 }, ack_pipe[2] = { -1, -1 };
	setvbuf(stdout, NULL, _IONBF, 0);
	if ((mount("devtmpfs", "/dev", "devtmpfs", 0, "mode=755") < 0 &&
	     errno != EBUSY) || (mkdir("/dev/pts", 0755) < 0 && errno != EEXIST) ||
	    (mount("devpts", "/dev/pts", "devpts", 0,
		   "mode=620,ptmxmode=0666") < 0 && errno != EBUSY) ||
	    (mount("proc", "/proc", "proc", 0, NULL) < 0 && errno != EBUSY)) {
		perror("mount device filesystems");
		goto done;
	}
	if (load_module("/modules/serdev.ko") ||
	    load_module("/modules/hci_uart.ko") ||
	    load_module("/modules/rfcomm.ko"))
		goto done;
	if (open_hci_uart(&emu, &slave, &dev_id) < 0)
		goto done;
	if (pipe(notify_pipe) < 0 || pipe(ack_pipe) < 0) {
		perror("pipe");
		goto done;
	}
	emu.notify_fd = notify_pipe[1];
	emu.control_fd = ack_pipe[0];
	emulator_pid = fork();
	if (emulator_pid < 0) {
		perror("fork HCI emulator");
		goto done;
	}
	if (!emulator_pid) {
		close(notify_pipe[0]);
		close(ack_pipe[1]);
		close(slave);
		hci_emulator_thread(&emu);
		_exit(0);
	}
	close(notify_pipe[1]);
	close(ack_pipe[0]);
	emu.notify_fd = -1;
	emu.control_fd = -1;
	sleep(2);
	mgmt = open_mgmt_socket();
	if (mgmt < 0) goto done;
	if (set_powered(mgmt, dev_id, 0, &status) < 0) goto done;
	printf("Power-off status: 0x%02x\n", status);
	close(mgmt);
	mgmt = open_mgmt_socket();
	if (mgmt < 0) goto done;
	sleep(1);
	if (set_powered(mgmt, dev_id, 1, &status) < 0) goto done;
	printf("Failure-injection power-on status: 0x%02x\n", status);
	if (status) {
		if (set_powered(mgmt, dev_id, 1, &status) < 0) goto done;
		printf("Recovery power-on status: 0x%02x\n", status);
	}
	if (!status) {
		int teardown_fd = dup(slave);
		if (teardown_fd < 0) {
			perror("dup HCI UART for teardown");
			goto done;
		}
		close(slave);
		slave = -1;
		close(mgmt);
		mgmt = -1;
		sleep(2);
		exercise_rfcomm(teardown_fd, dev_id, notify_pipe[0], &emu,
				&emulator_pid, argc, argv);
	}
done:
	if (mgmt >= 0) close(mgmt);
	if (notify_pipe[0] >= 0) close(notify_pipe[0]);
	if (ack_pipe[1] >= 0) close(ack_pipe[1]);
	emu.stop = 1;
	if (emulator_pid > 0) {
		kill(emulator_pid, SIGTERM);
		while (waitpid(emulator_pid, NULL, 0) < 0 && errno == EINTR)
			;
	}
	if (emu.master_fd >= 0) close(emu.master_fd);
	if (slave >= 0) {
		int ldisc = 0;
		ioctl(slave, TIOCSETD, &ldisc);
		close(slave);
	}
	puts("RFCOMM lockdep reproducer attempt completed");
	sync();
	reboot(RB_POWER_OFF);
	for (;;) pause();
}
----- END reproducer source -----
