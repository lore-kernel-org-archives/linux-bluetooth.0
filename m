Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299809;
	b=10sk7HVG0GtWhvsd/T/vnrHjiZgfFoACiJTSCj2M7wGHcgdwux3/Cc8V3Z04f/yPgXtD
	 +Ocgq1l4mto3tVEXcPVuoxJhn72lblqW8F6kON3DKxVCM/4YiFCrUjWIzR+e4ZXorZl5S
	 L1mZONcJAbNMYi+yKcerNHaX/OI+GHTRPa1hDti6FeFm1wsMp2sVKpJkjSLtpzLurbRg3
	 TnWo6L4MwAMI7vwRy7OGtojpD1N9+eSNC4zTW9uHB9CggMpNw9/Km3wdsNbxDKatWk1u8
	 xqpbLhGmX5A7JCv38uSpZ+uN68zYctZfrG/Km0CONkdMnDHuwDh79ilT9YKVlfKQ2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6oPsI+2gIz/8nvNUsAOD0ezvHVpvmA5/pKBF4BQOFhM=;
	b=eyKWFLA/lBIqOT9mdm9GgnM07uC6R+onf196dbFMc9+FRVNPFnbYQUglPHmca904/zvd
	 qi4gGrnLbzMzg03grUIoxW2V8YvGAYOPblmwvzXaJVYT+485WQbew4v2i+UVuKvbGMFZq
	 39IHDxCeUdn1aalXLS4nTdASTojEMlwB+p/bbdfmUNYgv+GR4jveTNTWt8gA1f6JTWVOY
	 +/4rW2d67XaFi2qSiXRtqS0YWvDoLNSqIfJyZpKN2NYSuw8H05ixonZVbcVEt6MR2Hadx
	 E2Tkzx+n1kWCUQWm6++L2d3jpHBu/NIe1sdmlKc8EMGJMGJAenz4EA7Yf1UKL1Uv4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JtF0WwVJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jf9d0NxX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C97606D171
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 12:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C97606D171
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JtF0WwVJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jf9d0NxX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHHEk1091194
	for <linux-bluetooth@vger.kernel.org>; Thu, 3 Dec 2026 12:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6oPsI+2gIz/8nvNUsAOD0ezvHVpvmA5/pKBF4BQOFhM=; b=JtF0WwVJlwdRYHTg
	RZl/xdYndmG5p217LutH0WyEUrARtcSsULhu8Yc6nuOEJYOvlPtocTldmXTvd6Q2
	lC4zyQAksq37qfLxKAi/XDVgFb0onBJswNVHA14dwHUSFJflDwflUwO4ntsumHU7
	SmCwxu2tr/Uzgh0pTL9b2koRs//4sMrLKwNkaqYFvF23MuvW7X6xQBhPArPrQhFj
	WatW1Dj11eOmtdHWqLdcfj4kE+p3HvG0pQHU/9Rn7of3XJ1xqRxuGvZVwBwR7RzJ
	qL7goHYbL5KZYW7nTB+ajZRXtXqWQKRxKSs2BUaJyIg06Zp5rhNS1SwCCvpOiIYE
	i4tPGg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdte2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:10:07 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4485c1944e8so2062242fac.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 04:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299807; x=1796904607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6oPsI+2gIz/8nvNUsAOD0ezvHVpvmA5/pKBF4BQOFhM=;
        b=jf9d0NxXt6mhHwj6dOS38L0sTicJsDDTtysmg8bt5N+ydNzQlIVAt2FR1graNkMAS7
         SDiau3DQ6ns9dCClb3hVs7RPJkO2+J+UpLM6qIw4wszwCizg6ohJFVMjoVnH7kpvmGE8
         x8ZrtC8Q+KXM0q6h6YsC5dH+tOAYj3kNYRqSHNMe3/e73eKUUdKsB0+js0HApijp6lyS
         LonPGpOYaMrz+dLPDxhplYDza7mvC7CJ7Uq+Iv/aFpCoRjnjEgB15YYd3lV5QSwiRjuc
         iZJL1Ipp65fw+UcIr/WY12Bi7jUBJ+wL6w91wvHiaujC7RawjJUAuJ+7qB84RZZavlHt
         3+oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299807; x=1796904607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6oPsI+2gIz/8nvNUsAOD0ezvHVpvmA5/pKBF4BQOFhM=;
        b=WWl8o3Z+hAssLvs7cLxb82zYnOmQqniiP2AWWDEaRNJZXsu1qG37EHjbeQuMbySNH8
         9DHKnmYEoy+ZtP8bzyJhWeQXSqZmLeo4NaHiSeuyhOFkgIqKTlgAdUmG3tOixV6+bhhE
         ZWnUbeUtj8AcloYW6o4OaBXJg/sXO0+cbwHYR6b8KtT9Gu8x3t1yxDx+ndSqVv75KjeX
         6yY0khKpGXseOvE1tvAusfKG5Fo0Ucfzi5k+Vfyhbgx9Sy+bZRLDMaej8PCgRQe+cvaM
         rXrvsUsjTTxjp4JuRwI+T6DVYYwTlCb7h5o2/8vkisF81LOWN9eCsjmi+/7+5rnvFjcz
         I3Jw==
X-Gm-Message-State: APuU4Z9kRTF39n7CYFbFRmXBEtoyDQsec8MsOoD7f1gH+VLOZMiO8ZdF
	buiNBxj5mnIXOPbRDe+gSc8SgilBjKBKal7t6hfYkDB8HhHPgvafosRXAGR/8PrYjrl2e9Xn6Qx
	KbEBqFFVEgA1U/OvJs5IzsZpYdxFg4zmMBDCoC52VinlRfK75B6izdjcUQTmkBYkO7IPTTQY=
X-Gm-Gg: AZFdTZcdR+cmjI4jX2EJQUCwD1dLKiC0423KrVr+4AcwOwxTvnjd5S0+NcWF5MHc96m
	VcgmoKdUXOKyW1wiWJ+jBK25oZ8JwZap7bMueHzO8fu/jFztnF72+ZJ3kmbpGTA9c7YnzzzIuJ1
	1JOiHgreDLYIjkGaGNloOSuzhCo8NB1SccoHoZaSCrvzIu1gAwedr2zsoJYFo1oUMrBl0/1EYZd
	X9wWRUcDeoi1PfcZm0aMWjuw4cGpdNdsnOw5dNj9xwP3EPixDzq4UDsxIHU11d4UE7zipg/y8WY
	CG3cIazkgwKJbMMmsZmC7TQe3DpNngAL0jxiomUqh14y2ENU5uBdO0JcU0imhocCq9j/YnXOErN
	NppjrcXwpgXGTdCibOlgWfPAxWE/047PwwpNTWq9D7hdQQpQshvpEhPR5gyg56Aalm127UzPyXE
	0jtkMg81rSGQB/uyjVIRA=
X-Received: by 2002:a05:6871:7c10:b0:4a8:e240:4392 with SMTP id 586e51a60fabf-4e14d77dd21mr1908190fac.3.1796299806734;
        Thu, 03 Dec 2026 04:10:06 -0800 (PST)
X-Received: by 2002:a05:6871:7c10:b0:4a8:e240:4392 with SMTP id 586e51a60fabf-4e14d77dd21mr1908141fac.3.1796299806156;
        Thu, 03 Dec 2026 04:10:06 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm40280535fac.17.2026.12.03.04.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:05 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 04:09:43 -0800
Subject: [PATCH bluez v3 4/6] tools/test-runner: Add arm64 support with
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-tr_arm64-v3-4-8677b013899a@oss.qualcomm.com>
References: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
In-Reply-To: <20261203-tr_arm64-v3-0-8677b013899a@oss.qualcomm.com>
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Pauli Virtanen <pav@iki.fi>, Bastien Nocera <hadess@hadess.net>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: PebyTpFQ9GhuGksNl9R1N1A5xV5KjjXC
X-Proofpoint-GUID: PebyTpFQ9GhuGksNl9R1N1A5xV5KjjXC
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115c1f cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UW8u6GPafOAVS71PcgIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX6NR4nwNh+EvH
 cIAUVsb2TcYPP3ScFXmH1ynhYNRQ/6/MtZ8XGRDUTZR2HZb5kOBW3QJano4JYilWWEzQF3Krhey
 qvdWppir350AVn0sj3l/HZxJR8CuPwY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXyOWeqbzfwBbT
 KlymLf7uKxIy9IuCrRpGZFdiu9yQ6tzUajdfH+12zqpI+8CHdLG9xxqSdr+OvZ6UMhkjbJ69Dn/
 mjL8YQb6UnkxFPbKjQLCOZDPKEqVUhA6C62mZNWdp57Gtl/Ob6B1n2jlBBHJsFLe5fqvfsXYx61
 MLF8fxUbGf8vjrWIRuDW+OqsANcIRANGmyqPbZb4U+iqq5vOlWPq4Hoin/b29rRm1d4YwqqpQ8k
 Cs7mKiP9zeSMOPCVKl3ECFz5IRfNpgKMyrLkC/m2frR5aC5kAYZY4smjYGRsVgCz/lIugEkxvuW
 QnOBNGHf5/zSaBf/BjO0BhCdEgJhFxqYnu4QC7cr9WK8SG8eOf5gWJIXOFnru6tAAIjvzXgwsmp
 /ezvonKSGJHCWQJMeXaMhppDQdIvWfsHP1+df/KChN54Y7uGaWiD7Lo1YH+dgnsI6jc1VYUXCT1
 fEOIQSeL1phRMuKlIUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

Add arm64 support by:
- Using qemu-system-aarch64 with the virt machine to boot an arm64
  guest kernel
- Passing -cpu max or host, as the default virt CPU is 32-bit
- Using earlycon and leaving out the x86-only options
- Warning when /dev/kvm is not accessible, as QEMU then falls back
  to TCG
- Documenting that test-runner must be built for an architecture
  compatible with both the host and the guest kernel

Assisted-by: Claude:claude-opus-5-5
---
Note: the upstream kernel does not support UML on arm64.
---
 doc/test-runner.rst | 18 +++++++++++-------
 tools/test-runner.c | 49 ++++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 53 insertions(+), 14 deletions(-)

diff --git a/doc/test-runner.rst b/doc/test-runner.rst
index b5876e4f5108..35dee021d8a0 100644
--- a/doc/test-runner.rst
+++ b/doc/test-runner.rst
@@ -21,34 +21,38 @@ OPTIONS
 :-m/--monitor: Start btmon
 :-l/--emulator[=num]: Start btvirt
 :-A/-audio[=path]: Start audio server
 :-u/--unix[=path]: Provide serial device
 :-U/--usb=<qemu_args>: Provide USB device
 :-P/--pcie=<qemu_args>: Provide PCIe device
 :-q/--qemu=<path>: QEMU binary
 :-H/--qemu-host-cpu: Use host CPU (requires KVM support)
-:-k/--kernel=<image>: Kernel image (bzImage) or User Mode Linux binary
+:-k/--kernel=<image>: Kernel image or source tree path:
+
+    | x86: bzImage or User Mode Linux binary
+    | arm64: Image, Image.gz, vmlinuz.efi, uImage
 :-F/--virtiofs[=<path>]: Path to virtiofsd, or no to disable virtio-fs
 :-T/--time-travel: Run a User Mode Linux kernel on simulated time, with
     btvirt as time travel calendar (default if the kernel supports it)
 :-R/--real-time: Run a User Mode Linux kernel on real time
 :-o/--option=<opt>: Additional argument passed to QEMU, or kernel
     parameter with User Mode Linux
 :-h/--help: Show help options
 
 ARCHITECTURE
 ============
 
-**test-runner(1)** is both the launcher and the guest ``init``.  When run
-normally it builds a QEMU command line and starts QEMU, replacing itself
-with it unless it has to stay around to clean up after a ``virtiofsd`` or
-a passed-through PCIe device.  The same binary is re-executed inside the
-guest as PID 1, where it sets up the sandbox and runs the requested
-command::
+**test-runner(1)** is both the launcher and the guest ``init``, so it must
+be built for an architecture compatible with both the host and the guest
+kernel, and fails otherwise.  When run normally it builds a QEMU command
+line and starts QEMU, replacing itself with it unless it has to stay
+around to clean up after a ``virtiofsd`` or a passed-through PCIe device.
+The same binary is re-executed inside the guest as PID 1, where it sets
+up the sandbox and runs the requested command::
 
     ┌────────────────────────────────────────────────────────┐
     │ test-runner (launcher)                                 │
     │   ├ virtiofsd (optional)  ←─── vhost-user ───┐         │
     │   └ qemu                                     │         │
     │      ┌──── guest ─────────────────────────────┴─────┐  │
     │      │ kernel (bzImage), init=test-runner           │  │
     │      │   ├ prepare_sandbox()                        │  │
diff --git a/tools/test-runner.c b/tools/test-runner.c
index fcf9621c3505..3c3c21269984 100644
--- a/tools/test-runner.c
+++ b/tools/test-runner.c
@@ -128,20 +128,25 @@ static void strv_cleanup(struct strv *s)
 
 	for (i = 0; i < s->i; ++i)
 		free(s->strv[i]);
 
 	memset(s, 0, sizeof(*s));
 }
 
 static const char *qemu_table[] = {
+#if defined(__aarch64__)
+	"qemu-system-aarch64",
+	"/usr/bin/qemu-system-aarch64",
+#else
 	"qemu-system-x86_64",
 	"qemu-system-i386",
 	"/usr/bin/qemu-system-x86_64",
 	"/usr/bin/qemu-system-i386",
+#endif
 	NULL
 };
 
 static const char *find_qemu(void)
 {
 	int i;
 
 	for (i = 0; qemu_table[i]; i++) {
@@ -150,21 +155,26 @@ static const char *find_qemu(void)
 		if (!stat(qemu_table[i], &st))
 			return qemu_table[i];
 	}
 
 	return NULL;
 }
 
 static const char *kernel_table[] = {
+#if defined(__aarch64__)
+	"Image",
+	"arch/arm64/boot/Image",
+#else
 	"bzImage",
 	"arch/x86/boot/bzImage",
 	"vmlinux",
 	"arch/x86/boot/vmlinux",
 	"linux",
+#endif
 	NULL
 };
 
 /* A User Mode Linux kernel is an executable with the .uml.setup.init
  * section, through which it registers its command line options.
  */
 static bool is_uml_kernel(const char *path)
 {
@@ -420,16 +430,19 @@ static char *const qemu_envp[] = {
 
 static void check_virtualization(void)
 {
 #ifdef HAVE_GET_CPUID
 	unsigned int eax, ebx, ecx, edx;
 
 	if (__get_cpuid(1, &eax, &ebx, &ecx, &edx) && (ecx & (1 << 5)))
 		printf("Found support for Virtual Machine eXtensions\n");
+#elif defined(__aarch64__)
+	if (access("/dev/kvm", R_OK | W_OK) < 0)
+		fprintf(stderr, "No access to /dev/kvm, falling back to TCG\n");
 #endif
 }
 
 #define PCI_DEVICES_PATH "/sys/bus/pci/devices"
 
 static char pcie_bdf[16];
 static char pcie_driver[64];
 
@@ -894,16 +907,18 @@ static void qemu_signal(int sig)
 	if (qemu_pid > 0)
 		kill(qemu_pid, sig);
 }
 
 static int start_qemu(void)
 {
 	char cwd[PATH_MAX/2], initcmd[PATH_MAX], testargs[PATH_MAX];
 	const char *fscmdline;
+	const char *earlycon;
+	const char *noacpi;
 	char cmdline[CMDLINE_MAX];
 	char *argv_strv[EXTRA_OPT_MAX + 64];
 	struct strv _cleanup_(strv_cleanup) argv = { argv_strv,
 							ARRAY_SIZE(argv_strv) };
 	struct rootfs _cleanup_(rootfs_cleanup) rootfs = {{0}};
 	int i, pos, status = 0;
 	pid_t pid;
 
@@ -933,54 +948,71 @@ static int start_qemu(void)
 	}
 
 	if (!virtiofsd)
 		fscmdline = "rootfstype=9p "
 				"rootflags=trans=virtio,version=9p2000.u";
 	else
 		fscmdline = "rootfstype=virtiofs root=/dev/root";
 
+#if defined(__aarch64__)
+	earlycon = "earlycon";
+	noacpi = "";
+#else
+	earlycon = "earlyprintk=serial";
+	/* PCIe passthrough requires ACPI and APIC for device enumeration
+	 * and MSI interrupts.
+	 */
+	noacpi = pcie_dev ? "" : "acpi=off pci=noacpi noapic";
+#endif
+
 	snprintf(cmdline, sizeof(cmdline),
-				"console=hvc0 earlyprintk=serial "
+				"console=hvc0 %s "
 				"no_hash_pointers=1 %s %s quiet ro init=%s "
 				"TESTHOME=%s TESTDBUS=%u TESTDAEMON=%u "
 				"TESTDBUSSESSION=%u XDG_RUNTIME_DIR=/run/user/0 "
 				"TESTMONITOR=%u TESTEMULATOR=%u TESTDEVS=%d "
 				"TESTAUTO=%u TESTAUDIO='%s' TESTARGS=\'%s\'",
+				earlycon,
 				fscmdline,
-				/* PCIe passthrough requires ACPI and APIC for
-				 * device enumeration and MSI interrupts.
-				 */
-				pcie_dev ? "" : "acpi=off pci=noacpi noapic",
+				noacpi,
 				initcmd, cwd, start_dbus, start_daemon,
 				start_dbus_session,
 				start_monitor, num_emulator, num_devs,
 				run_auto, audio_server ? audio_server : "",
 				testargs);
 
 	/* Make sure qemu_binary is not null */
 	if (!qemu_binary) {
 		fprintf(stderr, "No QEMU binary is set\n");
 		return EXIT_FAILURE;
 	}
 
 	strv_append(&argv, "%s", qemu_binary);
 	strv_concat(&argv, qemu_argv);
 
+#if defined(__aarch64__)
+	strv_append(&argv, "-machine");
+	strv_append(&argv, "virt,gic-version=max,accel=kvm:tcg");
+
+	strv_append(&argv, "-cpu");
+	strv_append(&argv, qemu_host_cpu ? "host" : "max");
+#else
 	/* Interrupt remapping is required to pass through a device using
 	 * MSI-X, which in turn needs the split irqchip.
 	 */
 	strv_append(&argv, "-machine");
 	strv_append(&argv, "type=q35,accel=kvm:tcg%s",
 			pcie_dev ? ",kernel-irqchip=split" : "");
 
 	if (qemu_host_cpu) {
 		strv_append(&argv, "-cpu");
 		strv_append(&argv, "host");
 	}
+#endif
 
 	strv_append(&argv, "-kernel");
 	strv_append(&argv, "%s", kernel_image);
 	strv_append(&argv, "-append");
 	strv_append(&argv, "%s", cmdline);
 
 	coverage_setup(&argv, cwd);
 
@@ -994,18 +1026,20 @@ static int start_qemu(void)
 	if (usb_dev) {
 		strv_append(&argv, "-device");
 		strv_append(&argv, "qemu-xhci");
 		strv_append(&argv, "-device");
 		strv_append(&argv, "%s", usb_dev);
 	}
 
 	if (pcie_dev) {
+#if !defined(__aarch64__)
 		strv_append(&argv, "-device");
 		strv_append(&argv, "intel-iommu,intremap=on");
+#endif
 		strv_append(&argv, "-device");
 		strv_append(&argv, "%s", pcie_dev);
 	}
 
 	if (!rootfs_setup(&rootfs, &argv))
 		return EXIT_FAILURE;
 
 	for (i = 0; i < num_extra_opts; ++i)
@@ -2195,18 +2229,19 @@ static void usage(void)
 		"\t-m, --monitor          Start btmon\n"
 		"\t-l, --emulator[=num]   Start btvirt\n"
 		"\t-A, --audio[=path]     Start audio server\n"
 		"\t-u, --unix[=path]      Provide serial device\n"
 		"\t-U, --usb <qemu_args>  Provide USB device\n"
 		"\t-P, --pcie <qemu_args> Provide PCIe device\n"
 		"\t-q, --qemu <path>      QEMU binary\n"
 		"\t-H, --qemu-host-cpu    Use host CPU (requires KVM support)\n"
-		"\t-k, --kernel <image>   Kernel bzImage, User Mode Linux\n"
-		"\t                       binary or source tree path\n"
+		"\t-k, --kernel <image>   Kernel image or source tree path,\n"
+		"\t                       x86: bzImage or User Mode Linux\n"
+		"\t                       arm64: Image, Image.gz, vmlinuz.efi, uImage\n"
 		"\t-F, --virtiofs[=<path>]  Virtiofsd path or 'no'\n"
 		"\t-T, --time-travel      Run User Mode Linux on simulated\n"
 		"\t                       time, with btvirt as calendar\n"
 		"\t                       (default if supported)\n"
 		"\t-R, --real-time        Run User Mode Linux on real time\n"
 		"\t-o, --option <opt>     Additional argument passed to QEMU,\n"
 		"\t                       or kernel parameter with User\n"
 		"\t                       Mode Linux\n"

-- 
2.34.1

