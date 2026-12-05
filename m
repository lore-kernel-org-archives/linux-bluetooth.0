Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451893;
	b=5Hl6sypQCTOCdj5llNROsjvnCUtXE+0MCpQtO4kjPSDU6r0lGixXOF9DzhXtmVHDOPC0
	 x4RR4o2oUD9z6OX+a+4/UYoxEW+MCj2/zhEMmIEZrTJHonoPpaddDjOa3sls2cWicIWnF
	 UjjZYrUDXDNfcwiqXZQg1yYkzZzjjAjxGOt9+VcmOXXIHR5ajYLUvf6XhN4ULIhCcNhke
	 SCXgyGCNz9P5SqBWxv/6BGqIltQ7eyaez6tAtL5TW3fE2Q3pF6N88INTahOYlySkj3G6q
	 AuVBrqLz1QKl0SUjW5+30L60b7fV0PXbhCl0Asyg0eL2ApeZpig6cVJ4sG96q/5bQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dUhMtoWSqS+ttGizxVZGmwwNnqvtcIli9D1hPRxUP1Q=;
	b=OlIYwVYNRJ0347XEUHUFQInU6QaV2U4I4QGR1a2VyJlZSnrNewunz7HOk64vO9fI3HdT
	 YC2LMe94tEQPys9WJjC1lblX2AOBpg7QxnXVYplIm3bcSeuHFWLSjyUXsVK2G98MZRCXj
	 XNVKToSQlcrlZRGEjzifN3yhp6XNqMv9LnqqrFgPfWfJPB2l7MpiCHo6FVSZ+MYrZZArl
	 /3/FzKCHg4M7d7lgFmo6E6ImKJzNnwMnqQTeEmNjn2kznMsRZCX80SEPFqK7ATchgssVF
	 o6yEL1Fogn3eEAUMrW97d8e2jMYNDTZ9C5pamBGfWtLLDflIlJgYEHBWPdAt6Q4DSKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVHRAIyc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fu/Juomv";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E43F606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 06:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E43F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVHRAIyc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fu/Juomv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55G9jT2524722
	for <linux-bluetooth@vger.kernel.org>; Sat, 5 Dec 2026 06:24:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dUhMtoWSqS+ttGizxVZGmw
	wNnqvtcIli9D1hPRxUP1Q=; b=NVHRAIycVUmYiX2+mTnfj1ZDNdJKf+FIRJrGc0
	ZjqKpwnCTWakjw6gyClFUZCLUnTZv+aK0y5Vtyh638QRlf4OQcuUCpk5rQk+b35G
	yoAL3zEodbTWMMmU1u+Tw4VUw3f7zazC/e3yRSuUXTua0Us7+BUiBy0fY4zCEVFk
	m7//Cmnve8KJFOHhIxeXBZsd/JJJRB+TsruobDgYZEv3atHHnLl+Mj+jNvoVxNUo
	bSnEmHG1sZ+rEvtxP9giYYCvspoPFg48NrKOZ0hqiJZSR5uQ8tLb2w5qQWVA/wOJ
	RPDNluPETiaqBn9jgZbeKfqiVgCr+aNut3O9cZs6LHPjsc0g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr06er-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 06:24:51 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb5b33499dso102479a12.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 22:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796451891; x=1797056691; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dUhMtoWSqS+ttGizxVZGmwwNnqvtcIli9D1hPRxUP1Q=;
        b=fu/JuomvZelnGHjZg03Lk9Qt5H8Ml+bkcr20aH/YNeARL25eD9dLjoOTNkzPj54N1I
         MHNLHhsX37EVD2KjeQgJ6kXJwipazLJg3tWNGLymwrpoJ/uuQiirTZhhmfVMrf5xrhaA
         JvhA0DimfYQ0ndgcSFzbnWKl4mWrwB4MHQNv+kcU01B9YG69/+N0UmvOU2c2fBRVjkp3
         Yw0Xy8wNMoCRUBs+ZVPGfXM+oHyBTe7x5h89eazcRxybGAsSPDUgS558eePk6tpQP8nd
         B7WasL2TJZ/yKCQKMuqXG5k9ltJveyr+nDsSspP6REtFZW7WKMX1sKMY57gp9QiYVV0i
         491w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451891; x=1797056691;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dUhMtoWSqS+ttGizxVZGmwwNnqvtcIli9D1hPRxUP1Q=;
        b=MOnvt//A7wCABxDHEde4LDPwQF8B7Rd1BgA08/ru+tmrlzDVzPhg4lT4G8oh/T0gDp
         0FGipYy5NCannS8+7FnBUrndyjjwFIIF5GQbOIY1r1SF0aOhpVWqHjtICcn1iE8mR3Ee
         4YMuMeo4n/y4o4OnxwfIeCsO+2Z3J1yTl+U6R4X0z7xNtdyN65f99ofJjIM81ze7ErF6
         ErlbrjLlD/9GOVBYDRhsoyFJlfbb/v9B/epE1aKHTPq+yYi736Ec3Rz0ad4wVNfsTqu2
         RM1U6pdCk2Q1/OaVgiryZwBwOCHRvkoCaXgPifXMdRomWelgIUjslET/HH2r0ZQdBua2
         Yd+A==
X-Gm-Message-State: AB4q+uFe1CFZWbhuBfJgpAcPGW9NEXZn5SxDjZlG6sG36KEeplhxqhuI
	hzFAy1NVSb2vl8RQFkPSekWvn4EWKBmbqInkTn6j90HVcVwlmFY/yhinnnVfE7FWkG9YIRvA/i5
	0/9Qrr5WqRD1Cff1h7jdFlEt5tWi77YYTU28pTUN/u4FBJhB4jmgOc5fn834emFgGCVVmnrmTCY
	lVFjI=
X-Gm-Gg: AZFdTZeyGDNjjefv1ztMqKnfyjMPpU9bAiZDU/P/UMa3+fL9bBQsHh3BQctLp+49Yoq
	qjwsDO58bqCXU6XRU3peB4i+IhRIESo3ndtKNOJTg0QvrjrM0KL23oeApKbuDDe64tkynEkqtNx
	Yu0j1gBdyJzGcqL6xSfTahN+VwjCICD5C9QqXQi3nrgpfwFfWOcFISYWjce+u696HfpfVuz2zNM
	uI4qvTWuBbMvGkKTp5i9Fz3+P5oHJyXBdAvdknPzTZv3Q7ZeKhkOKJfKY7TZtpE9+tYA4fPxg2p
	7dx8vyr5fnFZRtiLbRIM1wQ06LE2oUXjmu7cI3vJUT05VN3st9zAJugQ1U3Ah/QS9Ni4aR23Z+j
	w0sItftqAu9nMte4wdrhdffbvBdiB7OCGaJT8yorRFt6tJgsEZqN8OlDwhF9E3IUQWqdtkxakSB
	aUty/5YBOgqYJ5y6KSnUc1
X-Received: by 2002:a17:902:e546:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f1e83eebbbmr28946405ad.2.1796451890552;
        Fri, 04 Dec 2026 22:24:50 -0800 (PST)
X-Received: by 2002:a17:902:e546:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f1e83eebbbmr28946035ad.2.1796451889839;
        Fri, 04 Dec 2026 22:24:49 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm23769755ad.58.2026.12.04.22.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:24:49 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 22:24:45 -0800
Subject: [PATCH bluez] tools/test-runner: Add optional log path to -d for
 QEMU
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-tr_vs-v1-1-3de221f96895@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACyuE2sC/yWM4QpEQBRGX0Xfb1NjGsKrbBLj4kp2m4u08u47y
 89zOp0TQp5JUEYnPO0s/F4CJHEENzbLQIq7wDDaZInRVq2+3kWlui9y25nUOofQfjz1fNyfF9p
 5oy+qR8vWTuTW/wPX9QPrNfiScAAAAA==
X-Change-ID: 20261204-tr_vs-50f984d254cc
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: eeCaLULDkuf7MfOocduGlrL5gA9sD24S
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b13ae33 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=SWwZUv9bGrtjJoZqKvAA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyNSBTYWx0ZWRfX8FpQNz3cbknW
 lcEpDsN38XtjTpRwGpOOxEqxTS75ZSrKFaooFR7w4tKiiSsOh2vdn2kciMaTGACLGyWanyrVuV1
 XMw54ofJQiBUzClPv4HVU/KHax1cJgfPcNnAcX3ycZM8ARjAWM1/EXw1OvcOw5Lr7yTZDCOW7ic
 hq8VNrCUBhN2svHyaL+W20D5g/ejuksUK/CEuLeqyGXlUUO+X4pT2LJXjHWVHTe2BZfxDrAtsJy
 LnLEpEixPYTvnjVNudumM2pSto3no6cD1qrrVtXq2466+UWN0mtsWa5jZawFKZ38vTx+uc3vHcB
 0CWukbz2JjzMPVCwc5NjBGHjKE6i/lOfk6avca+fqzMp/JPPDU2tl5Osx6RiyasGgGndjZx3Vsk
 dG66TGeO5Gc2UCc6JmB+MYM+XtoENjtDpXQLW3F2gFbYf5NkZcPx85FqmrepvTEw4CQHmLk3wRu
 ON2m/zCNrt7DDPeBk7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyNSBTYWx0ZWRfX3pxsvnNdE4ru
 ZIGyQFPI6Ge5ASBhO2QMa2ljD+LoIsbPoMzGW95VV5NnH8pNEWdEoVnX/DU/ft76hhAOQ8StspZ
 pJkgLWfXCnNN5qo/VTTwx/RoiXr0BaE=
X-Proofpoint-GUID: eeCaLULDkuf7MfOocduGlrL5gA9sD24S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050025

Issue:
When running:

  tools/test-runner -u -d -k /path/to/bzImage -- client/bluetoothctl

bluetoothd debug level logs flood the console and bury the
bluetoothctl output the user is interested in. For example, this
causes difficulty finding a specific device in the scan results.

Why:
test-runner always starts bluetoothd with "--nodetach -d": -d
enables bluetoothd's debug level logs, and --nodetach sends them to
stderr on the console, where they mix with the bluetoothctl output.

Fix by:
Make test-runner's -d take an optional log path, -d[log_path]. If
given, redirect bluetoothd's stdout and stderr to the host file
through a virtio-serial port.

Plain -d keeps the current behavior. With QEMU, use -d<log_path> to
redirect the logs to a host file or -d/dev/null to discard them:

  tools/test-runner -u -d/tmp/vm_btd.log -k /path/to/bzImage \
      -- client/bluetoothctl

Advantages:
- Keeps the full bluetoothd logs for later analysis

Assisted-by: Codex:gpt-5
---
This is an alternative solution for:

tools/test-runner: Add optional mode parameter to -d
https://lore.kernel.org/all/20261204-tr_mode-v4-1-320f800a9063@oss.qualcomm.com

which uses a mode parameter to control how to start bluetoothd, e.g.
-d2 starts it without debug level logs.
---
 doc/test-runner.rst |  17 +++++++-
 tools/test-runner.c | 113 +++++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 122 insertions(+), 8 deletions(-)

diff --git a/doc/test-runner.rst b/doc/test-runner.rst
index 7ffcff72a2a5..4a6782dd5964 100644
--- a/doc/test-runner.rst
+++ b/doc/test-runner.rst
@@ -12,17 +12,18 @@ it launches a virtual machine using qemu(1) with the host filesystem mounted
 read-only inside the guest.
 
 OPTIONS
 =======
 
 :-a:--auto: Find tests and run them
 :-b/--dbus: Start D-Bus system daemon
 :-s/--dbus-session: Start D-Bus session daemon
-:-d/--daemon: Start bluetoothd
+:-d/--daemon[=log_path]: Start bluetoothd, optionally save its logs
+    to a host file with QEMU
 :-m/--monitor: Start btmon
 :-l/--emulator[=num]: Start btvirt
 :-A/-audio[=path]: Start audio server
 :-u/--unix[=path]: Provide serial device
 :-U/--usb=<qemu_args>: Provide USB device
 :-P/--pcie=<qemu_args>: Provide PCIe device
 :-q/--qemu=<path>: QEMU binary
 :-H/--qemu-host-cpu: Use host CPU (requires KVM support)
@@ -150,17 +151,17 @@ When ``-k`` is a User Mode Linux (UML) binary, recognized by its
 with the host filesystem mounted as root through hostfs, and powers it off
 at the end since rebooting UML starts it again. The kernel needs
 ``CONFIG_HOSTFS``, and ``CONFIG_VIRTIO_UML`` for virtio devices.
 
 ``-o`` then adds kernel parameters, which is how UML attaches devices served
 from the host, e.g. ``virtio_uml.device=<socket>:40`` for a virtio
 Bluetooth controller, or joins an external simulated clock with
 ``time-travel=ext:<socket>``. See `virtio.rst <virtio.rst>`_. ``-u``,
-``-U``, ``-P``, ``-q`` and ``-H`` need QEMU.
+``-U``, ``-P``, ``-q``, ``-H`` and ``-d<log_path>`` need QEMU.
 
 If the kernel has ``CONFIG_UML_TIME_TRAVEL_SUPPORT``, test-runner starts
 **btvirt(1)** ``--time`` as time travel calendar and runs the guest on its
 simulated clock: time only advances when the guest waits, so it skips idle
 time and timeouts take no real time, while the guest sees the same timings
 on every run. ``-R`` runs the guest on real time instead, and ``-T`` fails if
 the kernel has no time travel support. A ``time-travel`` kernel parameter
 given with ``-o``, e.g. to join the calendar of other guests, replaces the
@@ -360,16 +361,28 @@ Running bluetoothctl with emulated controller and audio support
 Running shell with host controller using btproxy
 ------------------------------------------------
 
 .. code-block::
 
 	$ tools/btproxy -u [1]
 	$ tools/test-runner -u -d -k /pathto/bzImage -- /bin/bash [2]
 
+Running bluetoothctl with a clearer console
+--------------------------------------------
+
+To get a clearer bluetoothctl console, use ``-d<log_path>`` to redirect
+bluetoothd logs to a host file, or ``-d/dev/null`` to discard them:
+
+.. code-block::
+
+	$ tools/btproxy -u [1]
+	$ tools/test-runner -u -d/tmp/vm_btd.log -k /path/to/bzImage \
+		-- client/bluetoothctl [2]
+
 Running shell with host controller USB-passthrough
 --------------------------------------------------
 
 In addition the above kernel config option the following is required:
 
 .. code-block::
 
 	CONFIG_USB=y
diff --git a/tools/test-runner.c b/tools/test-runner.c
index 1af9fa700d81..afdce2b0ba1a 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -50,16 +50,20 @@
 #endif
 
 #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 #define _cleanup_(f) __attribute__((cleanup(f)))
 
 #define CMDLINE_MAX (2048 * 10)
 #define EXTRA_OPT_MAX 64
+#define DAEMON_LOG_VPORT_NAME "bluetoothd.log"
+
+static bool daemon_log;
+static const char *daemon_log_path;
 
 static const char *own_binary;
 static char **test_argv;
 static int test_argc;
 
 static bool run_auto = false;
 static bool start_dbus = false;
 static bool start_dbus_session;
@@ -963,23 +967,25 @@ static int start_qemu(void)
 	 */
 	noacpi = pcie_dev ? "" : "acpi=off pci=noacpi noapic";
 #endif
 
 	snprintf(cmdline, sizeof(cmdline),
 				"console=hvc0 %s "
 				"no_hash_pointers=1 %s %s quiet ro init=%s "
 				"TESTHOME=%s TESTDBUS=%u TESTDAEMON=%u "
+				"DAEMONLOG=%u "
 				"TESTDBUSSESSION=%u XDG_RUNTIME_DIR=/run/user/0 "
 				"TESTMONITOR=%u TESTEMULATOR=%u TESTDEVS=%d "
 				"TESTAUTO=%u TESTAUDIO='%s' TESTARGS=\'%s\'",
 				earlycon,
 				fscmdline,
 				noacpi,
 				initcmd, cwd, start_dbus, start_daemon,
+				daemon_log,
 				start_dbus_session,
 				start_monitor, num_emulator, num_devs,
 				run_auto, audio_server ? audio_server : "",
 				testargs);
 
 	/* Make sure qemu_binary is not null */
 	if (!qemu_binary) {
 		fprintf(stderr, "No QEMU binary is set\n");
@@ -1018,16 +1024,25 @@ static int start_qemu(void)
 
 	for (i = 0; i < num_devs; i++) {
 		strv_append(&argv, "-chardev");
 		strv_append(&argv, "socket,path=%s,id=bt%d", device_path, i);
 		strv_append(&argv, "-device");
 		strv_append(&argv, "virtconsole,chardev=bt%d,name=bt.%d", i, i);
 	}
 
+	if (daemon_log) {
+		strv_append(&argv, "-chardev");
+		strv_append(&argv, "file,id=bluetoothd-log,path=%s",
+			    daemon_log_path);
+		strv_append(&argv, "-device");
+		strv_append(&argv, "virtserialport,chardev=bluetoothd-log,"
+						"name=" DAEMON_LOG_VPORT_NAME);
+	}
+
 	if (usb_dev) {
 		strv_append(&argv, "-device");
 		strv_append(&argv, "qemu-xhci");
 		strv_append(&argv, "-device");
 		strv_append(&argv, "%s", usb_dev);
 	}
 
 	if (pcie_dev) {
@@ -1575,16 +1590,65 @@ static pid_t start_dbus_daemon(bool session)
 static const char *daemon_table[] = {
 	"bluetoothd",
 	"src/bluetoothd",
 	"/usr/sbin/bluetoothd",
 	"/usr/libexec/bluetooth/bluetoothd",
 	NULL
 };
 
+/* Find the virtio port by name */
+static int open_vport_by_name(const char *port_name)
+{
+	/* Allow 32 bytes for the path and 256 for d_name. */
+	char name_path[32 + 256];
+	ssize_t name_len, len;
+	struct dirent *entry;
+	int name_fd;
+	DIR *dir;
+
+	dir = opendir("/sys/class/virtio-ports");
+	if (!dir)
+		return -1;
+
+	name_len = strlen(port_name);
+
+	while ((entry = readdir(dir))) {
+		if (strncmp(entry->d_name, "vport", 5))
+			continue;
+
+		snprintf(name_path, sizeof(name_path),
+			 "/sys/class/virtio-ports/%s/name", entry->d_name);
+
+		name_fd = open(name_path, O_RDONLY);
+		if (name_fd < 0)
+			continue;
+
+		len = read(name_fd, name_path, sizeof(name_path));
+		close(name_fd);
+
+		if (len < name_len)
+			continue;
+
+		if (strncmp(name_path, port_name, name_len))
+			continue;
+
+		snprintf(name_path, sizeof(name_path), "/dev/%s",
+			 entry->d_name);
+
+		closedir(dir);
+		return open(name_path, O_WRONLY);
+	}
+
+	closedir(dir);
+	errno = ENOENT;
+
+	return -1;
+}
+
 static pid_t start_bluetooth_daemon(const char *home)
 {
 	const char *daemon = NULL;
 	char *argv[6], *envp[2];
 	pid_t pid;
 	struct stat st;
 	int i;
 
@@ -1626,16 +1690,36 @@ static pid_t start_bluetooth_daemon(const char *home)
 
 	pid = fork();
 	if (pid < 0) {
 		perror("Failed to fork new process");
 		return -1;
 	}
 
 	if (pid == 0) {
+		if (daemon_log) {
+			int log_fd;
+
+			log_fd = open_vport_by_name(DAEMON_LOG_VPORT_NAME);
+			if (log_fd < 0) {
+				perror("Failed to open daemon log vport");
+				_exit(EXIT_FAILURE);
+			}
+
+			if (dup2(log_fd, STDOUT_FILENO) < 0 ||
+			    dup2(log_fd, STDERR_FILENO) < 0) {
+				perror("Failed to redirect daemon log");
+				_exit(EXIT_FAILURE);
+			}
+
+			if (log_fd != STDOUT_FILENO &&
+			    log_fd != STDERR_FILENO)
+				close(log_fd);
+		}
+
 		execve(argv[0], argv, envp);
 		exit(EXIT_SUCCESS);
 	}
 
 	printf("Bluetooth daemon process %d created\n", pid);
 
 	return pid;
 }
@@ -2173,16 +2257,20 @@ static void run_tests(void)
 	}
 
 	ptr = strstr(cmdline, "TESTDAEMON=1");
 	if (ptr) {
 		printf("bluetoothd requested\n");
 		start_daemon = true;
 	}
 
+	ptr = strstr(cmdline, "DAEMONLOG=1");
+	if (ptr)
+		daemon_log = true;
+
 	ptr = strstr(cmdline, "TESTMONITOR=1");
 	if (ptr) {
 		printf("Monitor requested\n");
 		start_monitor = true;
 	}
 
 	ptr = strstr(cmdline, "TESTEMULATOR=");
 	if (ptr) {
@@ -2220,17 +2308,17 @@ static void usage(void)
 {
 	printf("test-runner - Automated test execution utility\n"
 		"Usage:\n");
 	printf("\ttest-runner [options] [--] <command> [args]\n");
 	printf("Options:\n"
 		"\t-a, --all,--auto       Find tests and run them\n"
 		"\t-b, --dbus             Start D-Bus system daemon\n"
 		"\t-s, --dbus-session     Start D-Bus session daemon\n"
-		"\t-d, --daemon           Start bluetoothd\n"
+		"\t-d, --daemon[=log_path] Start bluetoothd and log to a host file\n"
 		"\t-m, --monitor          Start btmon\n"
 		"\t-l, --emulator[=num]   Start btvirt\n"
 		"\t-A, --audio[=path]     Start audio server\n"
 		"\t-u, --unix[=path]      Provide serial device\n"
 		"\t-U, --usb <qemu_args>  Provide USB device\n"
 		"\t-P, --pcie <qemu_args> Provide PCIe device\n"
 		"\t-q, --qemu <path>      QEMU binary\n"
 		"\t-H, --qemu-host-cpu    Use host CPU (requires KVM support)\n"
@@ -2249,17 +2337,17 @@ static void usage(void)
 }
 
 static const struct option main_options[] = {
 	{ "all",     no_argument,       NULL, 'a' },
 	{ "auto",    no_argument,       NULL, 'a' },
 	{ "dbus",    no_argument,       NULL, 'b' },
 	{ "dbus-session", no_argument,  NULL, 's' },
 	{ "unix",    optional_argument, NULL, 'u' },
-	{ "daemon",  no_argument,       NULL, 'd' },
+	{ "daemon",  optional_argument, NULL, 'd' },
 	{ "emulator", no_argument,      NULL, 'l' },
 	{ "monitor", no_argument,       NULL, 'm' },
 	{ "qemu",    required_argument, NULL, 'q' },
 	{ "qemu-host-cpu", no_argument, NULL, 'H' },
 	{ "kernel",  required_argument, NULL, 'k' },
 	{ "audio",   optional_argument, NULL, 'A' },
 	{ "usb",     required_argument, NULL, 'U' },
 	{ "pcie",    required_argument, NULL, 'P' },
@@ -2290,17 +2378,17 @@ int main(int argc, char *argv[])
 			reboot(RB_AUTOBOOT);
 		return EXIT_SUCCESS;
 	}
 
 	for (;;) {
 		int opt;
 
 		opt = getopt_long(argc, argv,
-				"au::bdsl::mq:Hk:A::U:P:o:F::TRvh",
+				"au::bd::sl::mq:Hk:A::U:P:o:F::TRvh",
 				main_options, NULL);
 		if (opt < 0)
 			break;
 
 		switch (opt) {
 		case 'a':
 			run_auto = true;
 			break;
@@ -2313,16 +2401,29 @@ int main(int argc, char *argv[])
 			start_dbus = true;
 			break;
 		case 's':
 			start_dbus_session = true;
 			break;
 		case 'd':
 			start_dbus = true;
 			start_daemon = true;
+			if (optarg) {
+				/* Commas separate QEMU chardev options. */
+				if (strchr(optarg, ',')) {
+					fprintf(stderr, "Unexpected ',' in "
+							"daemon log path "
+							"'%s'\n", optarg);
+					return EXIT_FAILURE;
+				}
+
+				daemon_log_path = optarg;
+				daemon_log = true;
+			}
+
 			break;
 		case 'l':
 			num_emulator = optarg ? atoi(optarg) : 1;
 			break;
 		case 'm':
 			start_monitor = true;
 			break;
 		case 'q':
@@ -2399,19 +2500,19 @@ int main(int argc, char *argv[])
 		fprintf(stderr, "No kernel image found\n");
 		return EXIT_FAILURE;
 	}
 
 	kernel_image = kernel_path;
 
 	if (is_uml_kernel(kernel_image)) {
 		if (num_devs || usb_dev || pcie_dev || qemu_binary ||
-							qemu_host_cpu) {
-			fprintf(stderr, "-u, -U, -P, -q and -H need QEMU, not "
-						"User Mode Linux\n");
+		    qemu_host_cpu || daemon_log) {
+			fprintf(stderr, "-u, -U, -P, -q, -H and -d<log_path> "
+					"need QEMU, not User Mode Linux\n");
 			return EXIT_FAILURE;
 		}
 
 		if (time_travel && !uml_has_time_travel()) {
 			if (time_travel > 0) {
 				fprintf(stderr, "%s has no time travel support "
 					"(CONFIG_UML_TIME_TRAVEL_SUPPORT)\n",
 					kernel_image);

---
base-commit: 96e805a6b6bb052d4d2e3d73dc2b703f298b0349
change-id: 20261204-tr_vs-50f984d254cc

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

