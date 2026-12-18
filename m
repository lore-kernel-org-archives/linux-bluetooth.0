Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561804;
	b=hZ0yi22587C9CONspW5T5swB0FDToIq3xeBZ66VchSF2n1DTo/HWe5yngWIUT4vxMTpC
	 JxyMyELPWpfptDFNl4j8U+PDaFi3VJ1fXtkBjcmbLgxALIhLn0BgZ4wSaS74W5vKlq0uc
	 svqH3zQpm9nVUjRsDExtTBKra44jR4lbZRfJKNjxDa+k3inMpTG/dVGSDKhV/fxdeGrCN
	 LKONmzPrc4177kLczDVX9p5NnmxpmwrR5OviKIPBFeDB0T0AKIr8NFAgf7mkPk+DW9ljq
	 wwT6dIY+Lk1+Z7rMF5TY/12pIcpRJRqNV0qXR5yuzFucbduqg+p65+veMyel7wT5NxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pwrm/o3DlfWKP0nlWcUbTALOh6/hgusGVmh9E3ouA5E=;
	b=mA4l5hM5/WXZbBoK4smc2sbq6D3V6pzq392+IBqDgsoczZTeNRx99pVoI8ysgoZCAK3s
	 10tUpNUZQz1VO4ubT54eQYyeobGlOaZxKwpb0gU5qtoza/bmMfg7NdkAX4vX0bpbx0bxj
	 xu3HV4lh6X9UqPxOewQVsMgp+aQKbThIWjq8aetIGBRkBE1Voas693HN2GAMYY7glcq39
	 ZyRmlH6Zraqih/b8cT6gPx2Jr0OUD96h9bGUEJS8Hlw1gRCH790OAfi8D4BIjtSG+6lks
	 dAANF83lRC+Nq7RwLLsYfo4y94I7yeEji++0Je3t24DK1jL91pB5av0Rir4QLgOgRbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mx74KNgD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrelRUku;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A49606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mx74KNgD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrelRUku
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu27Z2160111
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pwrm/o3DlfWKP0nlWcUbTALOh6/hgusGVmh9E3ouA5E=; b=mx74KNgDL/GDXKx7
	6FP0sPRhkGw0nVRb4w8t0ClR9qOjrX7Uutuy1zTktVoZRcl1PkGeXuhcT5mQsU0r
	jKAdx9FlHulQsxf11J+ru1hf3MbkblA/mXKam7ohVBsVHKGiHNKJs7KKHDmv9xG/
	pG/YgrG4sglZ97CVnddPqminuCson3nxYCFRe8abgvp9vygiKRqg4wAqZ/t5xno8
	wHnVH39zg7wx5z2/a7BYN5MXOtl61PS9eIel4rlJ3KzFiNPHR8hqzCYILzMBVgbD
	Gbhw0a1PS+PGaBlcCZxQG1z7dhUsmXn9vQhltVs7aDCqQlbbrP86eTApaLXViqw3
	UOgzkw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm312225-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:43:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389cc5fdf42so129229eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797561801; x=1798166601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwrm/o3DlfWKP0nlWcUbTALOh6/hgusGVmh9E3ouA5E=;
        b=TrelRUkuQycQPMrBwEBV3sLR/iY3i7D+/Uh+PNEe4mYm5LOtjEuKsghNHZRCFDzCKB
         SKz1KEaCE1GDiJ0i07GI/PbYQDwPKdTLQevqHaC3A2YRvKQgVFbJ0kV32rw17XPFq622
         zKgQW56O0fRVuXoI7YblpCSPBdhjIwu7wqXVeFimyEx+rkchUTdX0c7VR8Lam1ufnwYt
         r4qbi67wybRDUQxJGfjJE2VHcIpcXdBEpzkULZ2Hxgca7s54ZVAgVFHBbCR+N5X6Kz/J
         qGlNgBKg85HxFGAZC/WAt6VQz0hcGtcXPJ2N/9F0jw3vFk4UiW/wqjjyAgvkbMTj8eVG
         ygoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561801; x=1798166601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pwrm/o3DlfWKP0nlWcUbTALOh6/hgusGVmh9E3ouA5E=;
        b=JvuATAeGLIC6H5dpyc7tzze/6HCXj7ABYr7ykeFurvtAOCJBFkfU5XZct4e0fwgGjA
         6MyAUqDN00aScPRvHp31nsxVkMTCpTczBkAGBGz1o2Qq1+PxLKRMhSatlQxieuMhZmYn
         1YaIA+Pym3+PeXTaij3EI/7ykY9AiqkY2QXkLebftXo2o8cEyG9sEMG9kSoMCDPpa4ph
         7dibsv7bMXahHCoyAsvyZHQD1DfA5BlfFxGR57a+QgRQqp6kLBw9lVaMpRa/Lwkvw/wD
         x9ASTY8NZh15Tc6XMHNeEGkNgpQR7yHkMV7iWOZIFZcrSI97znTmNdPbvR4MlBq1+eno
         Rdbw==
X-Gm-Message-State: AB4q+uFQWmoiYVL1XDA/CFdVj+e7znfQ9vD8YormPmQeSGzfNTMPNNhA
	W1fOAGg8bpn5t8vZOe/j3Sgc9uOIRl2Ru7kZ23PXvpwmH54E7UwkLICb8c3E/A1LDxoAUUOnPGS
	HYNp1ybd0tBfwJPUeM3A1tDyoUi8JcgZs3IWxFcH5fRt7juhB11pUPkuQ8WlnDEvS/HC4qB1X9H
	DPIrQ=
X-Gm-Gg: AZFdTZdPg5Q4aj4TPYCy7HhhOpQEzYdEUV6aRKqxnyAnqgvi5yd8XPNQvabq/S3dPMd
	EoTz7s1mHmGiAGl5PI4GHIW6EmMF1UWTTC3vjFZ/UXauk3dCiedwvp5EIhMpNpFF1eZyPddKzod
	KGsCtGrSjH/CnxIcWK5yAwNGUFfzBLsydUEkJq8X/mGA9skdHlp97rmoKVISmRaUtBcklKPUCqX
	6o899VJYEMbEJZSgjG3Q96QctqVKQ35n1ZQkbOlleKladNz8oRmyb9viT5Gel+23xbySjtX7Bl2
	UrlqN1INgAAMXvV5wh3aHQ7Cnn5HPU0PI9Ph2+uHLECc0txS6FTJH02Xg86W277HIdGTyeUUmsr
	jYsRL1uJc6v3Zs00rIxrKAp+SJhnkWjCCQgYorbQQ//nLkZCDw9hrm21Y/Lz4N8tGTTh6PAxmXW
	rnFwWFT/OY4gH1HL/WiCnVPc+KHORnfA==
X-Received: by 2002:a05:701a:cc16:10b0:1b6:2f33:5324 with SMTP id a92af1059eb24-1bbffa5d5e9mr5212251c88.0.1797561800985;
        Thu, 17 Dec 2026 18:43:20 -0800 (PST)
X-Received: by 2002:a05:701a:cc16:10b0:1b6:2f33:5324 with SMTP id a92af1059eb24-1bbffa5d5e9mr5212204c88.0.1797561800156;
        Thu, 17 Dec 2026 18:43:20 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm21637543c88.6.2026.12.17.18.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:43:19 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:43:17 -0800
Subject: [PATCH bluez v4 1/2] tools/test-runner: Add optional log path to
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
Message-Id: <20261217-tr_vs-v4-1-b0d2fa9a6dc7@oss.qualcomm.com>
References: <20261217-tr_vs-v4-0-b0d2fa9a6dc7@oss.qualcomm.com>
In-Reply-To: <20261217-tr_vs-v4-0-b0d2fa9a6dc7@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfX8kw/3N83POk0
 qxKC9tNnWjRD1wUl1N8nJTDLK1lzI9VWDOT82U4mROX1V74qu7S4B4Qz0C/dMwe5ZllmYvbBmRJ
 Q1x8Z6ldILBBFh8dV8wEH8XoBgDvdCU=
X-Proofpoint-GUID: sG10DciSFpHErk47chpeRTyQy6Oym5wT
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b249dca cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=z2wKkkFtKJTW1wd1UtAA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfX57fCU4lbseT3
 su4v9HRXHHxXByETzuoyY3p3PCqlBS6ZusYIRQOt/IVqM8LVO1IhJJWh7XukUZHDGuynSP4h5p0
 jLk+HUOybvZFLcO/A8rE0m/DP2tiAf+dX1zpPE9vdp8xd9VMjoUk7V8UcsibaSiHFpX/oa12N6Z
 Ub47MMf7q4bsPG1TwjBEzTwmuKUxRwcDZcqa6vN0DdnNz0y8wQAi3IXPvM4x7SFrXvTw90qCXw4
 AHuyhUnGMIOoP9Y4B5osxVxtZqhA2MYrYZoeNo5n/l3+092/PZgu2CL84vFd14fxSnu4h+3juGV
 xieeZyt29JLCXGnjJZK7SrJegqNT+R3DeOoT8Nd81mo95QvcdynyylrAZpbmXAZX1Xsw7QpL4zN
 SyAxec54TR6IUZdHXw2wZ5TDy7kh3t3aR7gF08YNG5fjSiQ1GpUtwN4ImeqdrEF9naQGz5edksF
 +MqsxQ9BsQ7B5UreF0g==
X-Proofpoint-ORIG-GUID: sG10DciSFpHErk47chpeRTyQy6Oym5wT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180010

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
 tools/test-runner.c | 116 +++++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 125 insertions(+), 8 deletions(-)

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
index 1af9fa700d81..0fe5828cd461 100644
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
@@ -2112,16 +2196,17 @@ start_next:
 
 	if (serial_fd >= 0)
 		close(serial_fd);
 }
 
 static void run_tests(void)
 {
 	char cmdline[CMDLINE_MAX], *ptr, *cmds, *home = NULL;
+	char *testargs_key;
 	FILE *fp;
 
 	fp = fopen("/proc/cmdline", "re");
 	if (!fp) {
 		fprintf(stderr, "Failed to open kernel command line\n");
 		return;
 	}
 
@@ -2134,16 +2219,17 @@ static void run_tests(void)
 	}
 
 	ptr = strstr(cmdline, "TESTARGS=");
 	if (!ptr) {
 		fprintf(stderr, "No test command section found\n");
 		return;
 	}
 
+	testargs_key = ptr;
 	cmds = ptr + 10;
 	ptr = strchr(cmds, '\'');
 	if (!ptr) {
 		fprintf(stderr, "Malformed test command section\n");
 		return;
 	}
 
 	*ptr = '\0';
@@ -2173,16 +2259,21 @@ static void run_tests(void)
 	}
 
 	ptr = strstr(cmdline, "TESTDAEMON=1");
 	if (ptr) {
 		printf("bluetoothd requested\n");
 		start_daemon = true;
 	}
 
+	/* Ignore potential DAEMONLOG=1 in the test command */
+	ptr = strstr(cmdline, "DAEMONLOG=1");
+	if (ptr && ptr < testargs_key)
+		daemon_log = true;
+
 	ptr = strstr(cmdline, "TESTMONITOR=1");
 	if (ptr) {
 		printf("Monitor requested\n");
 		start_monitor = true;
 	}
 
 	ptr = strstr(cmdline, "TESTEMULATOR=");
 	if (ptr) {
@@ -2220,17 +2311,17 @@ static void usage(void)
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
@@ -2249,17 +2340,17 @@ static void usage(void)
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
@@ -2290,17 +2381,17 @@ int main(int argc, char *argv[])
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
@@ -2313,16 +2404,29 @@ int main(int argc, char *argv[])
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
@@ -2399,19 +2503,19 @@ int main(int argc, char *argv[])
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

