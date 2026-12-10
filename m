Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921445;
	b=WrrW9gNeA2gHTfTjmRsdlwzR9bWjMw7wqIZmUedaEyXDtAAejZaUqBPkql7P/eHTBaLl
	 QocKDTT04sJ0L13Z34Zbx6xfZodxfxmIdeOXCExjIJm0IL8HXv5f51G5pkiFQk/IZRkJR
	 r7il/C9foJioaAsAgwYd7S6evuGRySueUx7bLEy2lIwIIAYEZk3C4nEqH4BlvBbKeAN0s
	 0KWb5bFRpMZvmqt7cBCioIci0d34L/QmOu+TOm8o9Wfmmsbv1oea4trQEmWrZKz3Kwsp7
	 kpQFKIwaBnyGI3+hMjToCMtXxWjv+qsYYkHNx19jzhlpj5FtkUnghDVSYCjJ81y8U8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tc1LpKiI3H0NNxDiD6ftz9im6ZfgB2T5nqMh/rYpmAk=;
	b=AW4kRXWIuqTL1RKorHepWcZZOACiSATEoeLM308/syNG4siCE6IJwxA0UPe5a/e2R+RL
	 UA40ktYNnlE9hO6uH2GqPYhwAS9SDcGaki2oDdKx/hB70S8SoqYGhemJPxAGF4M2K4VYv
	 JDpILm0sJYi/E5Yn/9P11oBf/zhEQmxgnUO7VeJiu6Ynmz8wxVJDwwkBo2u7xAy8Vh3VM
	 LdSduwDPhuQedU9S8/uOqCgC61pCQ92JpiJhw4QG2BbpQRJRYied6wjfRKFM8kDKS3aa/
	 45eCHFMx46BxT8nmIjLUNOxdwhPILrTWY+OpXRnaOhmVt70WjfOMBVvFYxO1FzkoUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHa8zFq8;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F7C606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F7C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHa8zFq8
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so41857137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921444; x=1797526244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tc1LpKiI3H0NNxDiD6ftz9im6ZfgB2T5nqMh/rYpmAk=;
        b=uHa8zFq8qSozKPdw+G0WnSBmLKgNrjzfKOIEkhw9CUTxGIgLkdeG6xTj6N+RSdCqPB
         JMbDz8oahq3oBGxl8Ka2e8ugSe5w2AiEQnQRG8RUB16ZeatT/+mEy+BunEh3HKhsVzrN
         tjF8rkFwgrw0PIDiTrCI/+/OeOGWLTkBM4OG/0cq0fO0CQnjLIz/LIPn9h7oA+uJhZH8
         UZdbORvZeACYpBCDHXAIiqJJ+b0Jt1VLI5F4jXl7WDHC8Gu7cHq5Z3Qw8UEUnEhhswij
         8HbngoS0ZuKJyRiyKT7FvgfWi5iDlqmfYwEHdYgzKByYsaNehfx2TCQJdQ+eB735XxX6
         F3fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921444; x=1797526244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tc1LpKiI3H0NNxDiD6ftz9im6ZfgB2T5nqMh/rYpmAk=;
        b=n0wYKK9enVxLG0d4YLfTq385xyyTi7KzWdDjXD9KFkUPyT4k04vsoXCjhYDJKY9esm
         9dJQuEfMiDUWuCAdgcwoL34ZlPQE4ftLvjZ18X/qRepSs7bZPblcVZLWNqmnwBrYTTm/
         wzh6Oy3kXoKw3CojOg/GjWd8HdgTRiqDTrIgG6Bc/2PXCwEi4b+kSW0AL4TBCva3fQDN
         qUKvhIqvX96Rz93j99WQMyfULtjmrGEsctdjZvhSOHII9W6NklEpSTRkp4jv5F7uJ1Ac
         +X9sMF7CpGeVr2RtbtygFPPMXxBUCkYMRMkhO1eWaxm37mEy5FIsBZX0LjbQnrfWs++Z
         sGcQ==
X-Gm-Message-State: AB4q+uFN6tQLR6mBzgEgN6NaojmzW7HVBK/5N5D6OSN8xz2dnUs2wi9H
	b2exKypNXaa8OJqXhGThlBBYK91x4us9jAgXg8O/BFZhFwFmcz7dhYc9EfBH2Dkg
X-Gm-Gg: AZFdTZdaaIy8H0XgwPKWlBL2Ho/BpPB9Sfi4DIeaLW7l+Jf2xzpdENJjOqF5XDlZIaj
	h1kEWDxHS0sYhYEgmUXj/iNjGPjSP4lp6/yXAkgYU7LNFx6y3jcxpdljfxWX7rQqOoRWEWVPmzW
	VbrSq70cBSWVqO/8gZEi91R51bVtsJMCd/nmDGmUWBmG1g/HfrsjyqBYqmV96HRlY7CaS3qFR26
	mo3D8rqqj9FEPAr/68F2FKJHlKaI0rTFuNwpdtvsv43HwIk1fRctFRnvDop/KtLAmY+ncDB/lh/
	ljBWTJ36+PPp4ARcWB09ATl2GnFUjIZPcfUhTefXFAcNm1ZrhtGOLea0SPjQaYHfkFOmlTOalMD
	1dIyshBMxhqNe9B07NMwt5/hGeNtlMkLg+bpIkq7FWZVm549klw8x1nmF2G9cnkOPNDWM2mEDFz
	UylJV4R76itQGavj/eacuG1kvvd1nnbZJEah0aJ9FMc8AdGXtq6MZuc+Ppp+gY9ODzyJIkxcu6L
	MNmZlQL/xZDMUfU+6FzraPAg4TFu6GxUyeK5ZGTLlF1RlSf8KyxT/ZaPq4pkK4LrAGuiB0LTknZ
	Hr4i33Xm//QUPX/CkoAuAbw8KvUJYat99EKr1NFgOfgUuc8gThBvVTjN6VQ1t6ndMYxda6Cpgc5
	WqBOVPouf11fejeiW6hfzAhiy/RtV9imFM2ckNijMo7fE+PpDb6DJgt3pJmf5eoDC0XRpEJTKP9
	On
X-Received: by 2002:a05:6102:604c:b0:79e:373e:8216 with SMTP id ada2fe7eead31-7db488720cdmr3616566137.0.1796921443889;
        Thu, 10 Dec 2026 08:50:43 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.43
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:43 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 34/39] test: functional: add broadcast restart test
Date: Thu, 10 Dec 2026 11:49:58 -0500
Message-ID: <20261210165003.3579200-35-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

This adds test_bap_broadcast_restart, restarting bluetoothd of the
broadcast source and checking the sink loses the BIG and synchronizes
again once broadcasting resumes.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index e0034d9155f0..32b67f8700e5 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1886,3 +1886,38 @@ def test_bap_unicast_power_cycle(unicast_hosts):
 
     transports = list(expect_transports(initiator, configured=True))
     acquire_all(initiator, transports, cis=2)
+
+
+@host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+def test_bap_broadcast_restart(hosts, restart_bluetoothd):
+    source_host, sink_host = hosts
+
+    def sync(sink):
+        _, m = sink.expect(CONFIGURED + TRANSPORT_RE)
+        transport = m[0].decode("utf-8")
+
+        sink.send(f"transport.select {transport}\n")
+        sink.expect(r"Enter bcode\[value/no\]:")
+        sink.send(f"{BCAST_CODE}\n")
+        expect_all(sink, [ACQUIRED, f"Transport {transport} State: active"])
+
+        return transport
+
+    source, sink = start_broadcast(hosts, "broadcast-source.bt")
+    transport = sync(sink)
+
+    # Restart the stack of the source: the broadcast stops, so the sink
+    # loses the BIG and its transport goes away
+    restart_bluetoothd(source_host)
+    sink.expect(rf"DEL[^\r\n]*\] Transport {transport}")
+
+    # The endpoint of bluetoothctl is gone with the daemon, so it is
+    # started again to broadcast, and the sink, still scanning, syncs to it
+    source.close()
+    source = start_bluetoothctl(source_host, "broadcast-source.bt")
+    source.expect(ACQUIRED)
+
+    sync(sink)
-- 
2.56.1

