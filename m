Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937147;
	b=TbYxVDIRAmICOHce+N1olS3iUDrZ864ngZac3SWl4Gq+clWPKLpS+CH/MGtltzrLQNrc
	 RVmNWGrefoirE0jwpor9/2pfNviEKxgcrKO92A6bEPTvUXuGAUuW3jrD/rSbiKPMxoeMf
	 gDbmGGqLi1dbObkyi4L55rpaQOs/7mJF63UCKQwTdCx47PNSJYgChKWm8z5uDhl0/DW2C
	 khaz1PvpBp9Q71glfl9CoWflsIoUySCcrkBsPQzuaH1MIV+ZKilwvNAvSnoRaCCg/SGAs
	 feAVU7/JwQ5sakS1n+z8LTVXemkMKKadCCe03GaZ5Um5+p8Kq1gamZj1uBTrYVt3H3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tc1LpKiI3H0NNxDiD6ftz9im6ZfgB2T5nqMh/rYpmAk=;
	b=fcHo+xI2q50MhXXc+cd84+/cxzavCaJmeWGEPR1nKO5p0/x9yJo5CnV6cxJ1IP9Z2bVj
	 KvPEWnpNBUIAYlvqmGIZd0BvpxBSebdlOYgnLAXx0Dx8ehyS1+QIOKWl7GqNlFBkzyQAs
	 BdbQRDszuNAQHZukfmOkGdxQa85JsVkCuBf+okKU081Mz1prL79L8oixSZLhqVm6Wp8Se
	 VNBzkrs/aiE3wcFiyZnNl0WKJdyYcx2S0vAVV3S40WQjMm5GaatryCHJExih1encWpKbS
	 q2YNzLM3Xo5I2thxVE+EmBkODGzlPk4uB7hTGs+qp+pSYs3rVjPb0tcpfAa9OFOAzag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5j96Jso;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37645606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37645606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5j96Jso
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so940691e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937146; x=1797541946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tc1LpKiI3H0NNxDiD6ftz9im6ZfgB2T5nqMh/rYpmAk=;
        b=n5j96JsoGnLeuQvTxhpxXEW6M6S2CZostyPwLoxj0lkZI0veC6cokJoebSClTTEcYl
         hzdWdWYUlpWCyDyja9d7hCAv4gtfdEA5G+DzBk3a+GQbcxwdir38LxWXeXI+AZ1qmmnq
         4x+i06+IDihRtflKc4icnT3M5cGX6+PAsbcfZqD2wUaxJVFP4AhkEi9UILkuhsCYso3w
         KMgMofPsTxSse5Z3fG3KbA3tenP76iIc6jqW9DXBC3Z+arADaOVmiH4IKg6UvMdE1okz
         p3gyphzGe/1ekmX9v930poR0Sg7RZifNiREqFZEXJ23iN8ClVjNBAAf7cUc6T8Q0ScyK
         sAYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937146; x=1797541946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tc1LpKiI3H0NNxDiD6ftz9im6ZfgB2T5nqMh/rYpmAk=;
        b=WQpCgaDtfG++afcdOYMYfIm3NQY4z1siEqVc8qG1T0WXgx4oUVyomgVp+uuYVlpwlN
         sfRS4RpHKRWouXLh5K5RxHxlEN0vFaCBnr08trqh3E9Lj9DAbXTTl2QYbQO6RG/iHiAk
         haqcJJFAFb9kaNEzGMUS2pHk5Fg2p8pv06q+I6UZlNOag/u7yXxU8/vM4+0i+ECfIPrc
         VyWiVqU24Yr41+poFfYEYlRNfhehf9I3TP/JFqkqjY7dUcoLPsZEqinpiU94v2bNir5h
         iVNLjhUHmEFr/EOFegwGLlk34nhzMrEL8LetAhMfZGA2eqdHFE8j6lX+mnADnHLsctdp
         AIDA==
X-Gm-Message-State: AB4q+uG9MI3yNV8Yop5HGQrm8QGlCdyuqAJmpBSZsflBo2AzAcwyaXW9
	+Z54XyNqy8N3Q3NPT/R6WHsh9EHFkU7zXQsQBw+MZrPMNE0T+qnmirc5zIubK65Y
X-Gm-Gg: AZFdTZcNEEVSn+ZIjODbVLjP9kXpHngMPymP2VLzjU4jxBBeeaLtUuRLHivYymW3SVW
	VlVZZfQHu11Hji6k+ewcDcqnHRhN5V2ZwebVJO0J6hi3lScaO3jzBYWnTv7UyKxRQ9vBPaGQ0YN
	M13nyGBfQhazxvZmAfgxNiy2KAzG+bubyPFHORRC411blYP9PG1aldFIamDGtrsqMzPsVRZ86X2
	CMYAplljBnpdRBrSPZpOlLwswD3h27FiNJBFLPG/NoykuPmBjgVCC54WIUY/YQt5SThqF6yWqDr
	IRzUb8k8Qm/vwab94vvhfLR37mMqf3xCXBq22ud9TF9byGkcw/WVYOe5ydpjMhGbGx64H54CWyP
	pHTYgk/DxcS1CnKnEFfBovKG/BQCUgm1Rjn2iRPq6OpbWV57FzPbIparvQIYPi/dwv0PmUhLZdd
	8e3IyaB/Q67pFASF4PFgNPdl7LBLLpIW8w7t0xBW+i79qDaCkRAN1xbf/SJXtpu83a0EHCwTLdj
	OrVgvlBsm5pMvmVk9WLbvagv6152ILB8ap/BGWrsWIDOqyc9BlFfkR/QpLcM2JODyD+u+Tn2rBD
	mcK2GHM+oXiq5J6rCQclXVEvzgMECcAd8L54flE2g+3pQF3BAHqA99SfUm2WQeGhZzaCHtHy6AG
	zqsKAmyXEwi/nd/w6a04IjD1djtRMoHw0zF1bJFNUjooY8VLEAYiT5gQ=
X-Received: by 2002:a05:6122:4b14:b0:5f0:3a4c:dc1e with SMTP id 71dfb90a1353d-5f06800b422mr225536e0c.9.1796937146179;
        Thu, 10 Dec 2026 13:12:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 34/39] test: functional: add broadcast restart test
Date: Thu, 10 Dec 2026 16:11:42 -0500
Message-ID: <20261210211148.3821870-35-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

