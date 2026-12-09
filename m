Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849452;
	b=Q7BerVMo6tOmkp1wnhQfafHgG4DOLjV3A/ec3yjFhVRl1rO3ehOjjmuYGAhJ3vPEFzZK
	 9vwwn/RNeWqUP6h3adGLmymviO9NqlbUrYS8pylDlMkTWIr4Wv3Ry9dsrA+GyD7J5mcVP
	 ZHfdECVrJD+uoDrijH02nyqp75pi407OecUyPgzXZpWwiPNmRlNDb7PL1WtE016vpc0HV
	 QXGpTdL7k4knGRkX3rDx/LF4kPdeDzzsYYXN0YFPBJdYBx0XYmG+USFh8LtasaVIZLL41
	 VoLVjJtpFMUcGtpNX4VQnY3recUKocIUz5Tpy1Mursah3a2rT0iEWRMwr9I5BqtvSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
	b=yrA9PEKvZIt+7/I4y8C6uRIXgDDVkFgkxnSPNxc6eMeVRikzTfhHgvY9Ry9LQYp/2a4B
	 CDd1IOk/5fmU8CsFAzm1AN5YdpTtTpcvwfOtA9UjUPatn2zvOcUUCw36EXZ7Kn/xc76mz
	 /f+QB0vu1GKnRjicDxtxmPSsoh5fBlLJ3OUURmy8+pxh4+s/TNINUNl9ZK195Qki86U23
	 U725isXGwMWR9TNB7fTY6g8gkzx61o+QCg8YeRDbGF2/K17fiMQTw4nDS1uHxqVf/45Ts
	 QswEe7FNAnKXxLSg65sBFxpc55rlOWb/L8YaXvImupqKRGkYNqtWi0RQCoA33X8S3zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VuYU/UOJ";
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAAD606A329
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAAD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuYU/UOJ
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so431743137.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849450; x=1797454250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=VuYU/UOJV6uFJIqG2S6hemdTqz39mlI8emoL+UACf0x6NIM+nVw108MDeSLIq5vGv1
         ix0KHBEWEsNWy5DbO0xmFVbr8oh4JvyrQEkOzHtbH+7uvGs6RkykxmiYFu/UGYLmlmxs
         rzcXgI24IdwXeEJK5pbr8ut0X/H7CxzeWnSez0GQWaZ0XfZR4UqD5jwI5TQdR/MuHkSz
         6uqsHTBt/SToTMVwaODwB53VznALQO0xleftMSJBlwlMVcZzIcaQtFXg9xxBLNGCWOVN
         5IW6pvSPA55hLNrmueopFR7/TatNIWl0bUtDST77v52EtqMARRtMDNhxY6jO7eNoaq8M
         H7qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849450; x=1797454250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=jQ2ebubgm0yx+i4hV3r/aQtrmDtIVStLnwxwBXDUU6vjOvaJMWYA/opIpn/+gnUpYo
         4b7TylNhsn1i7j+Yx/uId7B2WEcGNQcOWbNv+9qzuDvG6IoGOLprcFA+a3fE2Qik3zgH
         jCBmK6HkLZgmMdZ+usLop+jkMLwrgW6TeVSjAJu/8dZ5D0UO943wsEcp2rXLHKssD7pQ
         kda7ph08wXBy2nCCBKc4P/cHlrPOS8dTnXtsUQIdoyrMwjFFgRxW8LCiUvKdMRd1UGKx
         BtMpfEYNkUrbNAzv2bS62tSmneMoNgX/cvAy5En29OIIKCJCVYnWIf3VUsJXtBjzzpSa
         S/vw==
X-Gm-Message-State: AB4q+uFHsCvxT2VkVLC/SoLTMlFbm0JLQP6jWsBv3ur3QuaYEMNbGMM/
	yQPBxlBxBFKWk/ahcpGJheC+rbBCycneIrUi0Mm0hgNDzoJwGBoiSDDqoje2jA==
X-Gm-Gg: AZFdTZcaLLd9nLtqo/uFZdESHK6E69XcqExoA1Ci+Ehlixhv9JRiiiRI/OFeYRgAKYh
	ZC0V11qAwbq2v1Vxyj07vP4MCP1fp5vvbZlmW2kL61mcRrq8B68x20zcFFu+ihEA/jXbF29mYFI
	h8sU3GMl5nPPmOoq9p0XXRGuxJmntIkPFKEJgkyyqNGXMbafi2uEQyVSDPWaZ0zRHd8PcyUXwR0
	G+F9+8AAz2ZYsHsUJVj6FTKVYxupVyJudfEAEltmFF2cjelN0lBT8moe5JiMem05+wPZPnMtBEv
	slkLyCJ3CXzyiIWJ5D61oJT9Rcikid49T4wkMZuO32BfYQCXDbmRBi7mswgOzkaeAwt4tCHKmpA
	sutZuZ+MsblWCUCQwBDQZjulzABKj7U8xwNSpSMAEm2/+NKAXCizB/VZCL7Xbgo4WslFh44+kC/
	2zU8ZRLdXF7ntA7DYjpMpI6niE8BBlMFNBG8r9g0MymPwujAdpmULKVat8/sPQzpyHiRrnzC5DV
	daAYLtyOg8RxC1ijTsfeffuypnEsTQEqLlJiePOCIopb60teQ2pJxDGgXQGvXmS9JVSk/YRM3sP
	p7J2wSZYL/YlDmKBgDlX/s84rXoF169XmcPeS/hlsOJNHJ2hORI1g+YZMwjZEQ+PVWbolW96uLE
	Sf4+zlsddbk/mBau7mRajNeYeNOFsv8aRlR79nAuoJD4GMpZSQfMkUBI=
X-Received: by 2002:a05:6102:b12:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7db48e982e7mr1803451137.10.1796849450060;
        Wed, 09 Dec 2026 12:50:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:49 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 03/17] doc/functional-obex: Document Object Push test cases
Date: Wed,  9 Dec 2026 15:50:23 -0500
Message-ID: <20261209205037.3312681-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe sending and receiving a file with OPP, so both the client and
the server side are covered on each host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-obex.rst | 68 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/doc/functional-obex.rst b/doc/functional-obex.rst
index 6cca30978b42..349c84cdcc72 100644
--- a/doc/functional-obex.rst
+++ b/doc/functional-obex.rst
@@ -88,3 +88,71 @@ test_obexctl_list
 :Expected:
 	1. ``Connection successful``.
 	2. ``ls`` prints ``Type: file``, ``Name: test`` and ``Size: 4``.
+
+OBJECT PUSH
+===========
+
+Two hosts paired over BR/EDR, both running `obexd`, one sending a file
+to the other with the Object Push Profile (OPP):
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |     BR/EDR      | host1                  |
+	| OPP client             | --------------> | OPP server             |
+	| bluetoothd, obexd      |                 | bluetoothd,            |
+	| bluetoothctl -a auto   |                 | obexd --auto-accept    |
+	| obexctl                |    OBEX OPP     | bluetoothctl -a auto   |
+	|                        | ==============> | files in /run/obex     |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> files are transferred towards
+
+The hosts are paired with `bluetoothctl`, as in test_gap_pair_remove,
+see **functional-gap(7)**, whose ``auto`` agent also authorizes the OPP
+service on the server. The server runs `obexd` with ``--auto-accept``,
+so the objects pushed to it are stored in ``/run/obex`` without an OBEX
+agent.
+
+The client is driven through **obexctl(1)**, which can be reproduced
+manually with:
+
+.. code-block::
+
+	host1$ obexd --auto-accept --root=/run/obex
+	host0$ obexctl
+	[obex]# connect <host1 bdaddr> 00001105-0000-1000-8000-00805f9b34fb
+	[obex]# send <file>
+
+test_obexctl_opp_send
+---------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Write a file of 1 MiB of random data on host0.
+	2. host0: ``connect <host1 bdaddr>
+	   00001105-0000-1000-8000-00805f9b34fb``.
+	3. host0: ``send <file>``.
+
+:Expected:
+	1. ``Connection successful``.
+	2. ``Attempting to send <file>``, then
+	   ``Transfer <path> Status: complete``.
+	3. The file stored in ``/run/obex`` on host1 has the same length
+	   and SHA-256 digest as the one sent.
+
+test_obexctl_opp_receive
+------------------------
+
+:Setup: As above, with the roles swapped: host1 is the OPP client,
+	running obexctl, and host0 the server, running `obexd` with
+	``--auto-accept``.
+
+:Steps: As for test_obexctl_opp_send, from host1 to host0.
+
+:Expected: As for test_obexctl_opp_send, with the file stored on host0.
+
+:Notes: Covers the same transfer in the opposite direction, so that both
+	the client and the server side of OPP are exercised on the host
+	initiating the pairing and on the one accepting it.
-- 
2.56.1

