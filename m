Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448590;
	b=OmNSdT3JZQ/amZdfe+pcD4H3kLUUT8JOmfzxKtP946fxxcbFxOK3vO9e18b6PJjfivAp
	 bfqCEFPgyN8Sf5N84h2QW4xY1EDBn9TjXYumsxOD158qoz0PCoZ+GlzOvtXnOyH+OqX2b
	 DfaAtVQFEG4c2jxWc72lMws4nVEZ/BfX2HUx9YoHk1ebBErF+ZYHeiBVojrIEYpWCXOVe
	 8tpSgx2Xh6oDugallWMZ9STUGH+7gnkB6L/9ZNvQ5k0PN1yfauncZguyBYuhRTT3aXlKr
	 AsxCzR+24dfnhM8aLWoZ74gXqnc/TIgFCtv/8X3umfTaskZ02LH7kq/Q3LzJULjWaIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oIQcvPzwckyf3NAhQlvWAOiqGh+KxiC6N2UiVCz2lJg=;
	b=Kpr8b3qDkPGABTPeRVTfU5WUQTpXkEf5gGjYUlLywZPtyYRqEhOWfTM5iW8EU/8ZIeab
	 zJB/OB6Ayp5zAK3JjWZDqcUOKDaWw/OOoRJVmJHBNSuAJIYMblX48spcXG8GXM1the6r1
	 VNXfcGirYjhayGI99jnDQJJZLxvOMz9FQn0QPYpbeJbZanzBQF0a6ZWMS2ua0siv8FWMr
	 sBvvmkXokkGTHiIcSeKUVOh943tiIHxZADdDHU+bzlDMRMkw8fQI+ZaTMnH3z2SEceWmy
	 GpX+NPx+NAs0npCI6ppNGw6oIRtGCra8PgKupNH5XviSGt4QleWghMhHz/mJji7pQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3ybsvek;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XZECtHmX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96D1606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 05:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3ybsvek;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XZECtHmX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55G9US946963
	for <linux-bluetooth@vger.kernel.org>; Sat, 5 Dec 2026 05:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oIQcvPzwckyf3NAhQlvWAO
	iqGh+KxiC6N2UiVCz2lJg=; b=K3ybsvekroRn6fKDQUiAQZctOtyQ5U54bBLyx2
	tKYDHCPJU9rQ9kIUe/ChY9FrtzSbG1OG5WJYV0lOLMBEw5BTpt3WMQXXJoI09QHQ
	AY9cNaVPW8C3cOiN85UcekROuKH5k5PhM/2DwDuzyYY9eSzBrZZYz08NR4faNSne
	QXuXndLWRrdsEA6T4Fx45SQlSLa/7J4CzFlI0niAGlyx8Iiu8PgcgR3Cgp0hu79p
	Hd7n+vgzZhJ185EgM7RwgBKXtElXIWU2w+6M7scK7YQaKRGeaMifi5SCrt3dquPO
	wcmO18XEOLUj9klORiFU90e9wt0YrreNzqsD8gDg/8OOcO8g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc03ah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 05:29:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-339628f2bbaso264160eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 21:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796448587; x=1797053387; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oIQcvPzwckyf3NAhQlvWAOiqGh+KxiC6N2UiVCz2lJg=;
        b=XZECtHmXoUYIr/0ZPcyV2NjWZbdU14waIR6TDwWaBL7XuGPURODIWvNcoLCKFpRKrV
         ZLL6Vsv6DY9CnEgd3knVwkTIabC41s1koy57zIbVzKnmUYYMhd3WRjvrjBuKMD+wug7b
         78/Bv/9Ou72pDO/XtWhObhpwmykHA+NQ9pNNOUYGcDAtJvdxPi1/7d6sKlsbAqpOA3La
         cRFjtdIEHLNZkNSmvKIBlZqJ2m1F7InDFhrHc91DmTwiN5DKSWhM4w5VQxfJQpMO8l7D
         HgekxxS4QE+NSodq2DJEDZIJqafiyijQ8WBbg01dr22x6Pp7SVznYK3IZul9EyCtG109
         Yy4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796448587; x=1797053387;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oIQcvPzwckyf3NAhQlvWAOiqGh+KxiC6N2UiVCz2lJg=;
        b=JXi6xTEH21dEA3ovsSUfjla11GwuIVGD4uqi+IcuaFm+ZeOvWmc8sP/rsBIYfAtCw/
         +7ATFmk3u4tsVB12cWw2jQvm4bw1s5bEjr0b1iR7z8wE5TmAa30bB0m6oAa4NtuoKPVl
         z8yiNGsplaaj9vZrEtG7ZqW+eRG1giRm1ZwysaDug6dKptJjkxQh2kUw87yzRXOX2zvm
         jCbu78o4ZUD1YRxVTMZfImDYU7QWtCzFjMq4BHr2IXQn/Mf4/4yNZ+XiAkQESXnbodiB
         HCKvaCG+fvoasokDYKZ61J8JTC6eEOHD4/pop2bgHdHqs3qM81/Yf+OI12nZCV8lZ/m3
         nxiA==
X-Gm-Message-State: AB4q+uHeauB5X98YTzQtQondByautDw5pFZM9iCuoYMLDnN4XNqlkCBa
	iMqi8DJGr/Kb3LI2p0buoeMcgmR4elT2gvZWkuVPgts533CM/TWf0uBziaeYClQxKmKhfrfe38g
	3xXKpV/01RPOvg5DnfSTf2ir685GQofXD2aOEJWDHRI9mHRUgypOMA3B+w19hQnlInyefQ2nebK
	8Yumo=
X-Gm-Gg: AZFdTZcTGz4GD71XEHT2mnpKvj/jZcB9pwNpWQhbDk7m+PdVEIlvvf+TeQxqTlxEpzD
	aTICCh2QHjJSYiaGAeBW5Qn4hLxXhI3PTZPPQixM75NPkSPx/wl3TERuwXx2GhDKm/LCRb0PH/f
	XbTvBWbzo4S19LiRWzfvMpywaUzN+HvPOYcTwjhMLw4A2zg5AWHbfZhI/LVatsi0Vze5VPfgshx
	kL6FEHVOf5N/0Z4OgJVixanyCFII/j1MZQ7mwDia9RhOGxUWYun9fJrE1nJ0mNUp9rustIEBEPa
	Gy24lhMjobg6jKrDDeLtWz5RXGXyqRpm+Cb4/MNPz6QZDOFfL6gTlrRk6mBb6EMdGCGMmMtzj5+
	Euuf4JmVj8/H5LkkY05XRPgGFhphIc9srVMAx7IzTgR+Ogixvyor/P/Xux4lACafWuHEnUr4MPS
	ZvM85An+H4hsVdO0JetJc=
X-Received: by 2002:a05:693c:83c4:10b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-3876045daebmr2830566eec.0.1796448587248;
        Fri, 04 Dec 2026 21:29:47 -0800 (PST)
X-Received: by 2002:a05:693c:83c4:10b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-3876045daebmr2830519eec.0.1796448586536;
        Fri, 04 Dec 2026 21:29:46 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm13638819eec.9.2026.12.04.21.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:29:46 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 21:29:42 -0800
Subject: [PATCH bluez v4] tools/test-runner: Add optional mode parameter to
 -d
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
Message-Id: <20261204-tr_mode-v4-1-320f800a9063@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAEWhE2sC/yWM0Q5EMBQFf0XOsybVIM3+imxEueXKYtMiQvy74
 nEmkzngyTF5fKIDjlb2PI0B0jhC3VVjS4KbwFBS5YmSqZhdOUwNCV1lRtskkzq3CPXfkeXtORU
 wv4V2fF/tF9NTPd8XnOcFYloxfHIAAAA=
X-Change-ID: 20261204-tr_mode-8a5b8f15086f
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMSBTYWx0ZWRfX5tG9dBQrkUiX
 UsBV+OIooq9sL0J4M/W8Lh2PcAMaRaYNevdpQuJQt4Gf8WpsLUulY1S6jWcL8WeAKSr/CB+GWMJ
 Z3pUCIrOK6+UUbjkpkwbxi63+YU0A5A=
X-Proofpoint-ORIG-GUID: mfD4jjo1zjkn0yDMOMLHqx18gGf8pe6N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMSBTYWx0ZWRfX7Vgl8bFI8Cei
 xwGP2oRQ1oqsKNlG1EKJts7QruiOW5DjwlO2EYJABwpTMm7T3O4OYgcORRDNJMIKlcMpYYKOOyi
 sn13vaW5POLAhy5RGHQ5+YsAaom2GioxdJPEUzhI33xuKc51+j+sowbm4HKSyboTE9PE7JRv/le
 uANAXW368GbqsTn1Q2jqDf759S9WukMTrwZOfJ86vvPiz4K3qY5mCTWmGBdknyikwOcoCqcIOc0
 P2Skb4ITEY5HX0+bqU0VkSwnpwzpCsDds9eYNkczOKjxcpb+ggTzAJdx9whU0W4bqvz7ySw12ho
 gS7Qycc0jaubDaYvLdcJReZNaUcEO++ZlFNAG4GBaICgsV+uDP6PQ2Qby63HmgFEVxuuspCpYXf
 07Ra9uqM9udvyxamRRxCPrNvui2rg6rZIKjIlV5tQVhgWYRbQkpP7xXDj3qVlYFHd2E6ippyHgk
 G2mnEEtIK+nNtgSCK8w==
X-Proofpoint-GUID: mfD4jjo1zjkn0yDMOMLHqx18gGf8pe6N
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b13a14c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=aMNsL5wVrnq4mCGch9gA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050021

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
Make test-runner's -d take an optional integer mode parameter,
-d[mode], which controls how to start bluetoothd and defaults to 1:
- 1: "bluetoothd --nodetach -d [-f src/main.conf]", debug mode
- 2: "bluetoothd --nodetach [-f src/main.conf]", normal mode
     where errors and warnings still go to stderr on the console

Plain -d keeps the current behavior. Use -d2 for a cleaner console:

  tools/test-runner -u -d2 -k /path/to/bzImage \
      -- client/bluetoothctl

Advantages:
- Is applicable to both QEMU and UML
- Is easy to extend with new modes later if required

Assisted-by: Claude:claude-opus-5-5
---
Will post an alternative solution, which redirects bluetoothd's logs
to a host file, with title:
tools/test-runner: Add optional log path to -d for QEMU

Previous version:
https://lore.kernel.org/all/20261125-tr_arm64-v2-5-4f02989f17ba@oss.qualcomm.com

Changes since previous version:
- Improve commit title and message
- Improve example usage in doc/test-runner.rst
---
 doc/test-runner.rst | 17 +++++++++++++-
 tools/test-runner.c | 68 +++++++++++++++++++++++++++++++++++++++--------------
 2 files changed, 66 insertions(+), 19 deletions(-)

diff --git a/doc/test-runner.rst b/doc/test-runner.rst
index 7ffcff72a2a5..5a7b7c780c0b 100644
--- a/doc/test-runner.rst
+++ b/doc/test-runner.rst
@@ -12,17 +12,20 @@ it launches a virtual machine using qemu(1) with the host filesystem mounted
 read-only inside the guest.
 
 OPTIONS
 =======
 
 :-a:--auto: Find tests and run them
 :-b/--dbus: Start D-Bus system daemon
 :-s/--dbus-session: Start D-Bus session daemon
-:-d/--daemon: Start bluetoothd
+:-d/--daemon[=mode]: Start bluetoothd, mode (default 1):
+
+    | 1: --nodetach -d [-f src/main.conf]
+    | 2: --nodetach [-f src/main.conf]
 :-m/--monitor: Start btmon
 :-l/--emulator[=num]: Start btvirt
 :-A/-audio[=path]: Start audio server
 :-u/--unix[=path]: Provide serial device
 :-U/--usb=<qemu_args>: Provide USB device
 :-P/--pcie=<qemu_args>: Provide PCIe device
 :-q/--qemu=<path>: QEMU binary
 :-H/--qemu-host-cpu: Use host CPU (requires KVM support)
@@ -360,16 +363,28 @@ Running bluetoothctl with emulated controller and audio support
 Running shell with host controller using btproxy
 ------------------------------------------------
 
 .. code-block::
 
 	$ tools/btproxy -u [1]
 	$ tools/test-runner -u -d -k /pathto/bzImage -- /bin/bash [2]
 
+Running bluetoothctl with a clearer console
+-------------------------------------------
+
+To get a clearer bluetoothctl console, use ``-d2`` to start bluetoothd
+without debug level logs:
+
+.. code-block::
+
+	$ tools/btproxy -u [1]
+	$ tools/test-runner -u -d2 -k /path/to/bzImage \
+		-- client/bluetoothctl [2]
+
 Running shell with host controller USB-passthrough
 --------------------------------------------------
 
 In addition the above kernel config option the following is required:
 
 .. code-block::
 
 	CONFIG_USB=y
diff --git a/tools/test-runner.c b/tools/test-runner.c
index 1af9fa700d81..a71088ed549b 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -50,25 +50,26 @@
 #endif
 
 #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 #define _cleanup_(f) __attribute__((cleanup(f)))
 
 #define CMDLINE_MAX (2048 * 10)
 #define EXTRA_OPT_MAX 64
+#define DAEMON_MODE_MAX 3
 
 static const char *own_binary;
 static char **test_argv;
 static int test_argc;
 
 static bool run_auto = false;
 static bool start_dbus = false;
 static bool start_dbus_session;
-static bool start_daemon = false;
+static unsigned int start_daemon;
 static bool start_monitor = false;
 static bool qemu_host_cpu = false;
 /* Simulated time with User Mode Linux: -1 if supported by the kernel */
 static int time_travel = -1;
 static int num_devs = 0;
 static int num_emulator = 0;
 static const char *device_path = "/tmp/bt-server-bredr";
 static const char *qemu_binary = NULL;
@@ -1578,17 +1579,17 @@ static const char *daemon_table[] = {
 	"/usr/sbin/bluetoothd",
 	"/usr/libexec/bluetooth/bluetoothd",
 	NULL
 };
 
 static pid_t start_bluetooth_daemon(const char *home)
 {
 	const char *daemon = NULL;
-	char *argv[6], *envp[2];
+	char *argv[6] = { NULL }, *envp[2];
 	pid_t pid;
 	struct stat st;
 	int i;
 
 	if (chdir(home + 5) < 0) {
 		perror("Failed to change home directory for daemon");
 		return -1;
 	}
@@ -1603,25 +1604,40 @@ static pid_t start_bluetooth_daemon(const char *home)
 
 	if (!daemon) {
 		fprintf(stderr, "Failed to locate Bluetooth daemon binary\n");
 		return -1;
 	}
 
 	printf("Using Bluetooth daemon %s\n", daemon);
 
-	argv[0] = (char *) daemon;
-	argv[1] = "--nodetach";
-	argv[2] = "-d";
-	argv[3] = NULL;
+	i = 0;
+	argv[i++] = (char *)daemon;
 
-	if (!stat("src/main.conf", &st)) {
-		argv[3] = "-f";
-		argv[4] = "src/main.conf";
-		argv[5] = NULL;
+	switch (start_daemon) {
+	case 1:
+		argv[i++] = "--nodetach";
+		argv[i++] = "-d";
+
+		if (!stat("src/main.conf", &st)) {
+			argv[i++] = "-f";
+			argv[i++] = "src/main.conf";
+		}
+		break;
+	case 2:
+		argv[i++] = "--nodetach";
+
+		if (!stat("src/main.conf", &st)) {
+			argv[i++] = "-f";
+			argv[i++] = "src/main.conf";
+		}
+		break;
+	default:
+		fprintf(stderr, "Invalid daemon mode %u\n", start_daemon);
+		return -1;
 	}
 
 	envp[0] = "DBUS_SYSTEM_BUS_ADDRESS=unix:path=/run/dbus/system_bus_socket";
 	envp[1] = NULL;
 
 	printf("Starting Bluetooth daemon\n");
 
 	pid = fork();
@@ -2167,20 +2183,21 @@ static void run_tests(void)
 	}
 
 	ptr = strstr(cmdline, "TESTDBUSSESSION=1");
 	if (ptr) {
 		printf("D-Bus session daemon requested\n");
 		start_dbus_session = true;
 	}
 
-	ptr = strstr(cmdline, "TESTDAEMON=1");
+	ptr = strstr(cmdline, "TESTDAEMON=");
 	if (ptr) {
-		printf("bluetoothd requested\n");
-		start_daemon = true;
+		start_daemon = strtoul(ptr + 11, NULL, 0);
+		if (start_daemon)
+			printf("bluetoothd mode %u requested\n", start_daemon);
 	}
 
 	ptr = strstr(cmdline, "TESTMONITOR=1");
 	if (ptr) {
 		printf("Monitor requested\n");
 		start_monitor = true;
 	}
 
@@ -2220,17 +2237,19 @@ static void usage(void)
 {
 	printf("test-runner - Automated test execution utility\n"
 		"Usage:\n");
 	printf("\ttest-runner [options] [--] <command> [args]\n");
 	printf("Options:\n"
 		"\t-a, --all,--auto       Find tests and run them\n"
 		"\t-b, --dbus             Start D-Bus system daemon\n"
 		"\t-s, --dbus-session     Start D-Bus session daemon\n"
-		"\t-d, --daemon           Start bluetoothd\n"
+		"\t-d, --daemon[=mode]    Start bluetoothd, mode (default 1):\n"
+		"\t                       1: --nodetach -d [-f src/main.conf]\n"
+		"\t                       2: --nodetach [-f src/main.conf]\n"
 		"\t-m, --monitor          Start btmon\n"
 		"\t-l, --emulator[=num]   Start btvirt\n"
 		"\t-A, --audio[=path]     Start audio server\n"
 		"\t-u, --unix[=path]      Provide serial device\n"
 		"\t-U, --usb <qemu_args>  Provide USB device\n"
 		"\t-P, --pcie <qemu_args> Provide PCIe device\n"
 		"\t-q, --qemu <path>      QEMU binary\n"
 		"\t-H, --qemu-host-cpu    Use host CPU (requires KVM support)\n"
@@ -2249,17 +2268,17 @@ static void usage(void)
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
@@ -2290,17 +2309,17 @@ int main(int argc, char *argv[])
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
@@ -2311,18 +2330,31 @@ int main(int argc, char *argv[])
 			break;
 		case 'b':
 			start_dbus = true;
 			break;
 		case 's':
 			start_dbus_session = true;
 			break;
 		case 'd':
-			start_dbus = true;
-			start_daemon = true;
+			start_daemon = 1;
+			if (optarg) {
+				char *endptr;
+
+				start_daemon = strtoul(optarg, &endptr, 0);
+				if (start_daemon >= DAEMON_MODE_MAX ||
+				    *endptr) {
+					fprintf(stderr,
+						"Invalid daemon mode %s\n",
+						optarg);
+					return EXIT_FAILURE;
+				}
+			}
+			if (start_daemon)
+				start_dbus = true;
 			break;
 		case 'l':
 			num_emulator = optarg ? atoi(optarg) : 1;
 			break;
 		case 'm':
 			start_monitor = true;
 			break;
 		case 'q':

---
base-commit: 96e805a6b6bb052d4d2e3d73dc2b703f298b0349
change-id: 20261204-tr_mode-8a5b8f15086f

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

