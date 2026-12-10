Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893129;
	b=iHCe/jwYZz4WzjuMMmIUdXG+tVQDEHhM2/UWb+GFLvr/VZVFKfh7t9y1m3Q7tJ2J8SlD
	 iYYehzaB41geBBs0XwQlBTQbMcdLQWsEmEViCNgvLyRA4XndsheNFMPErotFR9GnFbLyr
	 nftPgnQMETrOM4NJT2b1bfrQ5/aqS00mAtWc8wGC+jCfzLTAedj7egDhmzZpA+HNsiqx+
	 CpkXoWlz6TQiA9UsEL9O7h7wYrekOrGQRjhavyf2mEBrHr7R85QYQt4Vvoc+1emsjuU1F
	 sZ8I9M280WNLj7NKcO5OvMriL2qeG8ck9txndy3gfR+hvyN6gnpxkHXUqyg+2s945bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2Utd8fOzpYQP1SAmqKLTIiyLJHIU9rKmAY85QiVXuVY=;
	b=tD1FrxSCDGr+KAjb7ESz9m9wBNXNTbdcT8M4HXvDWnrt9ms9hdX1lSa5dFgaUGsbKijj
	 qjRLcYVhInAiNIgm2wGCu75NmYtz7bSQHXQzzybl1wTtzF4HNpXlpHYFjKHg5gK32eyBH
	 jE1r6bNCRJEtOcMTJlP8IohQhUVocpStYDuH8LVsNkkno2ooLcNcHurUETSBXNdnqzWen
	 5m2SWYUnEsGuuRbaPusI/LZD4Op916kvPGDNgdIErSkE/G9bdSmj4dzMpxA/ZNSXJOpmW
	 gQ1VZiAvq44JPcpb4v1W53oCD0CFjrmTBPo17zw2T2glGFOZFCVnuPrA66ktJ2ZnrsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBXVlCX8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSNsBrLx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8978F606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8978F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBXVlCX8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSNsBrLx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6AgYu2749118
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:58:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2Utd8fOzpYQP1SAmqKLTIi
	yLJHIU9rKmAY85QiVXuVY=; b=FBXVlCX8Vtv7QApD1x+WqCxzfw3hDFlX1yzQK9
	K8NCUsdNOkF5I09IZncGRqMLqox2Pa85H+fOpsbpWHF7daASUNSXJNHh0PovtLyt
	pftRX7DAUk0sAang7RxuzczpJqvyLTWdxheYxjYaS17wO6OFIA4o3NKlE5iXRc6k
	rZ9RFofTW3plKyVI5wjRwCPcdGwuq0aPnFVcFZH2HLB15qn89Pv+m67AXuCsVd0a
	bkjyvMSKUheZXkHYksdojdNJqXCsVUA4GRJCgEq/+nTxJXe4SRwAbVdazsT6EIux
	iFGeSFRXkMSNCjMO5dr2wYBmteFM62s/xmqfkAoq1D6at3zg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbd27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:58:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539474efdso456548a91.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 00:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796893127; x=1797497927; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Utd8fOzpYQP1SAmqKLTIiyLJHIU9rKmAY85QiVXuVY=;
        b=CSNsBrLxl9mKZbJURJpaXNxSqstrLB61G3Bh2itfq0lgFpTpHKZq9t4PdHUjp6xM9F
         AerUx6vX5Abrj5jEZJGNWKyt2Tdz5yBzYKOT8XBMpMnybGd5giBFNAD7BDpGmENeZA3p
         YBCJT3o1FlnLKkweI0nvGGLrCr6CO1yRqtlhjRfZ1EH85Pg482Fn98SNinRb49nazube
         8r2bSoi4tKfcmjtWV/fH9RsHxZwPVlPyRwckEXxd9TiLRydM28jOuWSq3dbHbJx/4mAo
         AaEV4xk6WhGNW5jwNKqTMgnG8+je9A/d/tPdLsVK3nqGbPeV/Rgii1EkC+3p+bbxZhEn
         JVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893127; x=1797497927;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2Utd8fOzpYQP1SAmqKLTIiyLJHIU9rKmAY85QiVXuVY=;
        b=0luY1kor0SgY9y8fSiHlN/qJe0Ja2KN6RyqeJiLUq1vXaVkSoT3cM6F2nJsdHnDVOK
         oUWO7GDKPFZHKzQX2z5J0nYDqlgyJvGjfDN+kNWN5pJTXqMTs8SsBaO0wj2y5tIbuvbk
         bFp/CoY08WgC/YlSw4OvaHkmzNm0xSF/JQ6IpTF3Y48wqtBErFu490zrcXwK71Z4tsqd
         Atc0oosd0wxHXq1pDI5XwnmDYHHJAjbLwSzNx5m1FK4JRce+qhfWVQyNAv1uxOp8FMJS
         ZDIlKmdxEknXgiZCvighlzWubJyKon9ScCKVQFOqtuudzUPKuUWIPRyGIFr3IktWVNWN
         nWyg==
X-Gm-Message-State: AB4q+uEa8vK6C0NNXN3pA+/V246viEpvQOSqmyq4YoysZCUhjKzlZzj1
	Xtxag6Xp0cGEkN5g+qX7NIvgbPrrErFMfU++v2cJ7L1fgvMnpsaQaQjGlOo+WvQPBDC4qja15A7
	6taYFn3Iv/nJH4QMErWf2jJcGYcie9EJ6d/UoE1/N9RKBN0SZeLxeB2IqGxN3dKA1dAlEgtFTwO
	h5BHGyscov
X-Gm-Gg: AZFdTZc9H9cMtYCT2OVUGdqjDgLi4LjJxAVz4z/m4PnGJpR0ADfb/X3ogL1H+0vYPnJ
	0xQRRW1YocMRZa0AiqCJAZHbC/RdIJ8dXppfawAjjYqJ0maGr+sUpC87youDr/gZmQ7CgbLLPSC
	1OSCPkh6f1NSSHBaTZLMK3XLv6fxjqu3nBVIMYfbbYskUL3soMpgB5gYq2ftJPrfuUfP8aVrtZf
	aYtAfscPtXHFT+Snu5WBIG6leEPxXC0OoQtVXOwlsbGYyykkxIF8+BfVjvqorbSeH8BVwH/3Zbb
	aifobN9rYCJCRF4bMyCloqOmNxw2x5lszbnTCb7ZUm5RiNUcjw5MW80qOUxogY9LX5fll/cV1yP
	+9hjsN3777QU4DcCrxyrY2fQycSO03xw/hHRdA9sp8PQSmSuamZSEtItprNhYIJdQsJTsv+wlSH
	T7wcg6dsoFDh6isrgPiPft
X-Received: by 2002:a17:90b:384b:b0:3ac:a11a:7c88 with SMTP id 98e67ed59e1d1-3b88069b542mr6718683a91.3.1796893126699;
        Thu, 10 Dec 2026 00:58:46 -0800 (PST)
X-Received: by 2002:a17:90b:384b:b0:3ac:a11a:7c88 with SMTP id 98e67ed59e1d1-3b88069b542mr6718659a91.3.1796893126118;
        Thu, 10 Dec 2026 00:58:46 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8ad735866sm333856a91.15.2026.12.10.00.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:58:45 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 00:58:38 -0800
Subject: [PATCH bluez v2] tools/test-runner: Add optional log path to -d
 for QEMU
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
Message-Id: <20261210-tr_vs-v2-1-c2d46a07d29d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAL1pGmsC/12NwQ6CMBBEf4Xs2RK6AgFP/ochBsoiNUC1C41K+
 u8WvHmZZCYvb1ZgspoYTtEKlpxmbaZQ8BCB6uvpRkK3oQMmmEtMUjHbq2ORJV1ZpC1mqVIQ2Ie
 lTr92zwWaYaEPVL+Zl+ZOat4cG9hrno19739O7vif2kkhxbElRNmVeVFmZ8McP5d6UGYc4xBQe
 e+/o2gQb7oAAAA=
X-Change-ID: 20261204-tr_vs-50f984d254cc
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Zijun Hu <zijun_hu@icloud.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX3oSGajQvSmM4
 Hp6SEWgamAEL1WW433cYfbz7DiMbrWta8dttTg4Oktw2Nc18U/3vHOpUrWyvYKFhBGEkmgDg2gi
 R6OBWL5q2DJO1xha+Qg28DKZBtfeagw=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a69c7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8
 a=z2wKkkFtKJTW1wd1UtAA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: KKPgiXeaQSTAiZ5Z3XWMtOXV6Rd6r5Yz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX/QTh5ma1WyXb
 5YAzu6N1oghAn6yYh/ycTISSirfb3+YXb3Db75iOQzcVqYbjJ16QKneDJ7IdYWu37jCfxUeh8Pu
 KWfByFegfr1PqeYU4i39cNf920HrSubU7qN22RSmQphKkRp61p9jeZNvFHmtK79Dpiewi7TZeoj
 PgP7YlfkB+isIgl2mH890665wVOpcMgWv36LJ4iZULA9Ea5EJ1SkwVfI/PRtn796BM8tQ3w1o1D
 ysLVHKrfJTbbQx6sXh2lD0UIBJzxZT0EENnYqD5R8t3ED+0KFno5Ruw6dFMKXhTUokFINXszJCu
 9PM8T7sWkylcttZ4TEQ9U96AzWqgAIhstfUWEo0aXgiP2lQNE27JVNhJOmEJAe0mM6lD2ZtT2/c
 lc2WZvORKI2hv9Hfl6179hNb3PGHUh0exEcVtCAmyke9NvwywiGUD5KOwirNl3bUERKNyM+il4Q
 +khraQJT4A4POsHx0QA==
X-Proofpoint-ORIG-GUID: KKPgiXeaQSTAiZ5Z3XWMtOXV6Rd6r5Yz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100035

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
Hi Luiz,

This patch implements your suggestion from our earlier discussion [1]:

  tools/test-runner -d[log_path] ... -- client/bluetoothctl

If log_path is given, bluetoothd's logs are written to that file on
the host instead of being omitted.

Could you take a look when you get a chance, and let me know if you
have any further comments?

[1] https://lore.kernel.org/all/CABBYNZ+oVaMvVEr8Kpg+tzuJSYXqUFwLXa8fdS33zqmowqb3zg@mail.gmail.com
---
Changes in v2:
- No code change, add a link to the earlier discussion
- Link to v1: https://patch.msgid.link/20261204-tr_vs-v1-1-3de221f96895@oss.qualcomm.com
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
base-commit: 7059c22db485a2586c274a810df6489b011264b6
change-id: 20261204-tr_vs-50f984d254cc

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

