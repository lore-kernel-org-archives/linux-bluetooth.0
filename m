Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248583;
	b=xJ93KQJaK7JHA+6VAU8fdQzY1/1iXKUmELJ3ZLwZ7lz+jUK9ITpLzg0go1xG0aLbQBpZ
	 lMgo8/U95o+Bi+Lttsa1bwP4UHjJLxhfVkvf7VJ96ve/EATJTpTLmF22OQWRnbEGfgJ+k
	 SFguJQDc4RNGS55tG2tLpudGIlPacQJ9of/mtUEpP0j7Jgg2MIuCfhdyi0c1mB93K3Te6
	 MQFsnpDsRISSrmJcYt/2EYixX8kvMfo1itqNTHulW0S/hM51+UZ3ryTEe/4lfe9r7npZq
	 005zwkLqbzLYjELwCQOoWZpbz7OjGvjq1EaA1MBqy7kJ7C3lXTM180l6WZeB0iOpOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XRQ56rcBwBzsYQ79EYyT1k+61sSAHMLbYeKmoczp9V0=;
	b=yfHFFhVSaMCzy9B1wp4fAqpc55zFvl1605WvF8CMsAkVjLW2Nkwv0LaHHnA0yZecvBsj
	 wD/GcLPwLo8q+vwG49Hk9ouRhGpkJIhep/Q0F7BaT1x71L3fS/dpvMDnGpGJ/mSHG2F7k
	 W4TSkO1+H2ghgFSFCyLOPPNK/c6i2jCbItA3SEC3iXUGtWjG0hddZTdIls2rgvEb57h87
	 qxR97iJ3vg7oSXaNgZmf/k/XBW3TmSBIEhYfw86PUpEVg1d4Lf96PuTnlxBTzyUXpk5KF
	 idHGGLgu/wmYK69o4Mfs8to/dbLYg8wWwV77uFg6r0Zvx8/ikXOQtiUDNixyeEjS4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/l3TwOc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxI9rwYS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A705606A32E
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A705606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/l3TwOc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxI9rwYS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHlcN3928079
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XRQ56rcBwBzsYQ79EYyT1k+61sSAHMLbYeKmoczp9V0=; b=b/l3TwOch9jRLCnA
	Zhum14iXgFMqKfqD/YnO53ADydLHJTxNiFTVfIarVXdv2Zlb5TtVIpw1t+Tcq75S
	EEyAKIB88ZxPPsVXqCDIyjJJfXm44ZeFwW5nn1F7l/GI4Z1ljamUo640AMl8ghOM
	o20aIcCWA3C0XptEmYnaTR/6TExC+u7dAmJVku+1MCPqEnJedG1jLVqvD5VEpgg5
	Gztc6anWJvcF9rIuF7V1+ntLwWMLUYEiWa4nsOrwqkmF8OhBIIVH12HoLOjuUVkN
	466DnuDYT4b/MsjUrj9FYyYlONSfJJdOcElM+qoPqkFMY9i0tOKenRrA3Df2fv7j
	hQn1Lg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgahb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:43:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869c59c491so297115eec.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248581; x=1797853381; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRQ56rcBwBzsYQ79EYyT1k+61sSAHMLbYeKmoczp9V0=;
        b=OxI9rwYSHWW74d4SYxtv4l8afRZxz93mluy5MaaTowQioI78CO7kxr+lnswrTpOyoc
         k4Bc/NoHpX4fd0r++mbBX+KCh5nuHEIn0VBBvkc9Pm24mNfVnWgxPXgt4NzGX2HnSHrk
         XljjPzh8z9v6vM9Whkjt5ToRfgsv9LPRycNM5rYtf8/ZgM97RYsdY33kekdRI3wEfWiT
         lHyL1hmAHPsNz42azLGcUbBkU5qAnEZHvQ3mrbKD2/nWX9KcEIN1vmk9aoFTc0CYAb5N
         K39tD/1oWi/6/dJE8EJN9tsioEGfnikBWqe1CSdfqFGss4GFOOk4eWMVsG6uTgblXL58
         9l4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248581; x=1797853381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRQ56rcBwBzsYQ79EYyT1k+61sSAHMLbYeKmoczp9V0=;
        b=P7J/DsR4m6x/Pq1gMPVXeal95z7WSjekMkCX5jOv5JiWm5vAC4bvAMTdTkd4cBjDRB
         9CspfVhtaR+XjbSjIc3ZyQT+6lWHlYOAl/Un/mIlwJqQKRdd63O2N7qS8OI9hBHV3KJK
         a1fmeyoK7s6tGe6VNbifwnNjwSzLsE6+GcWCfjTYq0lDAh2NJUkmm+6HIj3YVd8SBjWh
         LNKTVWg/F52DZPWe5PE4ZkV/40lsl+3vUZlfA4ECRcHvAtDSQXnBPcfVgWDmwSNXxSqX
         +YUIG6gQ9DR57EA4A2gO8BSSM9JHw64ICWD5onfErWf6AhJfQO3fPplVoxU99gsDnjKS
         TvdQ==
X-Gm-Message-State: APuU4Z/v6y9JqvVAmbKMO8c8XQdIQjdqsGrDqDtINPmVqZJPxJ1LkIEZ
	ch+kk+UC2FibBTneWKHtiEtyaC+oTBEg1uytMJxme3bruAtafZgZ7ipcDca1MQ4bAz+hmm2WifU
	Xe3uNzLbz6wjaNE7mEX5GazJpAIHVlYyLxqPQtU8PPk11Jj938VyTkrmuUrBzPyenRwqOP04=
X-Gm-Gg: AZFdTZfANkdPXJPOVem5OlJi8kDmRr5VR3tHvHvkgNQ+cpK1gWcQwDL3NlT90s0SGT/
	BIo349Fla+KvNlv+0ni3LgAZj+fA/dwkOmj/hq2n5uuwZwlWze75R8prInIqvnYcX8XJDWMnrUD
	dWXn2xftsDW1xGPr24B92EQuNMc2ODQa9gt0gxitgh4+MWbe3dUrtbDGUSLyXHMY7cuK9r/nblt
	YwNrHRn9rEfv260tzdAZsKCmoQ2xur1PfxgQNKI8pNqLUjp8SAih4gb54BgPijlKLIfcfq/de3K
	4Opukgfqu7GAATOP8BDvPqVrysw+f7IFkcldGtVJ8njXqqltQuo76jD/EydEejdQbTAfcTfhsfI
	8ngCzX/A9LyVOu/hz4Xd/k+ndJQ/6XXGRgIs36GeWa7IUav3qVdg3JgBlo4BbXUStWPDTN4YH8m
	iEwQpptHnipxY7derC8Io=
X-Received: by 2002:a05:7022:b19a:10b0:1b5:d170:5f55 with SMTP id a92af1059eb24-1b6210e80d5mr9408270c88.1.1797248580398;
        Mon, 14 Dec 2026 03:43:00 -0800 (PST)
X-Received: by 2002:a05:7022:b19a:10b0:1b5:d170:5f55 with SMTP id a92af1059eb24-1b6210e80d5mr9408220c88.1.1797248579713;
        Mon, 14 Dec 2026 03:42:59 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm21992249c88.9.2026.12.14.03.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:42:59 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 03:42:52 -0800
Subject: [PATCH bluez v3 1/2] tools/test-runner: Add optional log path to
 -d for QEMU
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
Message-Id: <20261214-tr_vs-v3-1-cd5a22a86546@oss.qualcomm.com>
References: <20261214-tr_vs-v3-0-cd5a22a86546@oss.qualcomm.com>
In-Reply-To: <20261214-tr_vs-v3-0-cd5a22a86546@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: v9LoYUvCe0j4eJiRuA3vf3RJowAWkQYe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX6k1CY3WzN/j/
 6paNyZtt5fFXQSJ6LXUlCGSlK1CRDxdr344Iuj/t0Y4JX11i2NVoVTtH7TUE68PiXDxIej1Bvgw
 Mb1OhFT2Q0cn5LQMF8z2whsSh1wlmxPoIVwupJI/8stI91y+bMybjXqxxBVuHeXgnW49dQPbSRt
 EAPmr95EwLssKHuV69n1tURAFi+ov3qa/JxTV4KQ8T4syxSvH5YtPaR2qjwi8ul4UmYLvYfm+GH
 U9vsqlRK/SwfLF/JFXOuUpOjvqNVB9s9cGF5ij3CjKYjgKl45QHsis+CjfbBIkZxKwSxp4OPg3H
 e7pMrAyDmPe+h9iP76XBbRxNhV6izpxsZJctri1kjY6AMTeN4abd9HRBtDVU1iJ7bc24bj1d6fn
 E9eBta7btwqnUlvFzHW1IzVNpfEzmZjR2/OGCr6t4eR1aGdczZdbxpUYNeM0IuMUgwFJB2t6omG
 NAS3MuUAC/mJ7rUg3Bw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fd645 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=SWwZUv9bGrtjJoZqKvAA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: v9LoYUvCe0j4eJiRuA3vf3RJowAWkQYe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX/JYKUrgP9Rui
 IoS9h454NGN/OaXeuKxtrgIRRjZzJN4b3ywOvWK4owJ1H1W+0iimp85ESkhZ+sLj16NdMRmZBbo
 Hus/6HVQvv8PRmy1jdYUAqs56gYJlHo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046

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

-- 
2.34.1

