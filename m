Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937149;
	b=riafxOp2Tn8219ID2crNKJOkOcHJIvxoeM/kzS3DSOjfbxE9fL4QG6RZA01/YuwAllDM
	 2Q/5zcDdkVlXI2LYxcCCrFizoamd6M7Ncicq+hbSqejUOwQldO57lUGc7lLHwc33c8w99
	 G3dvv+fjxYcnj5HO3V+VLW9+FBBqDCycRyhvsAvmV77pIf4NPlR5VfEAHWS4L7Q1h1Ov8
	 iL2z+hFeJf7EgnULKtq0lQfBscaCY5Z3JUpS8WrE+ZAh54kxcvvvJFNWIdJ6S6+b96eWX
	 Ybb6OUIEZI7XgoCo+a6OsRF0EJs3+QQ69ayOn6FXcZ2uHZIyatQfRQ4oDr26H0up/ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLwNfUgdyMLEXR7nEKSHDQaX1zmI6xwKDg+QrzV2hUc=;
	b=cAgcXfSeb125BMYkL7E6odTL8b2qRjucAoulJMK3RbjkCmScuWXDwJjCcWGZKPaYSRxv
	 tX7z1aFO4PdZd6xmBI+8gr3rbSwLJ8mwMTbFFQr48jr0xbRtloBU4o/vNRW/vfDrP28jI
	 xArBszWn+r7/qkDUQxTFrVn6v1duANf4Z8qZXejb404rtlRqTjwD+zRb2FqmubaX+sGn0
	 eHy2rakEbLqLIOEPWQvO9hnnjbrLkZtLh/dW7FQg5BIT4Lo115E4l3nlwTD9q/KFzqgIk
	 +TvSbmIznOKToAJxcAQ7js6Iq6eagBbGoxsuw/WGAHrhuTvZh9UfjLcW24saWTR4crg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiNgDztm;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C361E606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C361E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiNgDztm
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so91345e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937148; x=1797541948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sLwNfUgdyMLEXR7nEKSHDQaX1zmI6xwKDg+QrzV2hUc=;
        b=fiNgDztmfZSFQZyddhXC2edK0kwDv6txYJJXIuJ2y9WJSP2R/VGwNii+mtiCTCEvJo
         s7wNHLGDpDWIQQ+kPQrUB0WevFnWouPUlVThpe8qWQp4zod7ZTxr4eB+JxyI3FCBcMAG
         UYY1cXv44RlNjL4b1dgEaxUl8zyKeht1QAcVR13gWJs3PZc5GLgwQP/zPHqiOLpQ93vs
         cnnWJl23Wk81hk/hKtq6KGuP1fCTpI0u/sKQYKcrtJUnQp1rtjRsz6TJPLhmaZmPvVNe
         Fkuzgr81OCgzr3CJpvhFiFYA4m4mRPv+FJ0EYtleJ0dY2Dbw6IqF00LNHelqpeYh69n2
         lE7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937148; x=1797541948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sLwNfUgdyMLEXR7nEKSHDQaX1zmI6xwKDg+QrzV2hUc=;
        b=Y7byeSU5nZu0/vzdQ2tfAjZ+zcEWwtAExc1imH5Uj9IMGiJC2ajWMcinyVHtmsuHdw
         fhlexG+j9ZyWZs21ckvGRajecf4NIF/kY3MJF0h3f4Wo5XgcccicqW6GLcH5bRcA4Qt7
         gLx7o65me2a/TdK3/qGEgX9/JaIgceg9AGaq4gB3Fxh/Jizy7VPlfz68VNoQ8nmeV2PB
         anU8bKYrImDMDGKf+GYeulChzF7cult529rnNLUWUcy1fkOH2HXh6yY/63XPjgPyMsSn
         ztMDlYcxZy7JK02TyRwhq9qODhqae20biOYLCBqtnCyuGSJ+r0s/ZHNRZ+YbiIMjKI+g
         ZZKg==
X-Gm-Message-State: AB4q+uEKDIUjWonU14V00zd6akeAZt3hZuCdEDrBWo8ZjpyEX2R6FhAR
	i/XXYsJODe9vpyXHcpEBPEjEmHgbO9RRM3GTBX9+E2hJwRL22LeLmP1gWJ+qMrJs
X-Gm-Gg: AZFdTZfR9IgaTqUOizrVOe5dtvGW8/Hz1IvCV4Ov6anWimm4xbAux2cUX1qf6fKtlUK
	4J32BbW0fF3vKL7B6ZcKmdFxD9HhJcPI+ycPtWZkzCpOngN0NdL8Hjg1W6t/p8gu7zJILVnLJr7
	mS8fraqDz2rF6pTpeA7T682crbmSIS+++lcbci1ZQlxyH8tWaIHaiWa5ea5GH9Ra9i27Y5+kl+p
	7LK5ZdKBmLo53djjoaJc6YqUmAO400ifSvxg4xQ4dlNIbOnWkLb28sObZOECSjQ42woDbdrzS1s
	UNEzX/9eRskuPlKzmPramCUa1OOgfMbR7ciWRY/3cBMQgyYW0rumwtrYXT3aqjRrtX66vtw0Qv4
	5eobII7zvo6H0Zea77rAZWS6w6GzSOah0peEUR8LsMC1FmfZO2ma+trqr8MZQrbQbw4UIUm/4k2
	mD27lLD0wEGJ3ts/4IB+yxrJrCnnph5QOq2e2Y4a1UUGb5fqpnRrbrtCAcFTn+x+TJfrukTtLMq
	Sl7FrBIrDfYGHOg8NFHlMoUVGV3oL9HQSCkfC2Bbxi/nP2bSnW8yutSGjnO5aeS3VrW9dJweUDF
	w1PP2+jMpQMA3atPmbsru/J5vzjv2n6GClYpv885ponZhq2qPaATu5+okSPmEGwoGGqFSdCH/UO
	XCR6wgAjERNVjgu3l8JaAL6vx7ohku3RIJFblUvYNGgO472Ot7kErwcw=
X-Received: by 2002:a05:6122:8f8d:b0:5ec:3e18:b06a with SMTP id 71dfb90a1353d-5f067371e22mr695390e0c.0.1796937147783;
        Thu, 10 Dec 2026 13:12:27 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 36/39] test: functional: add unicast with inquiry test
Date: Thu, 10 Dec 2026 16:11:44 -0500
Message-ID: <20261210211148.3821870-37-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_inquiry, checking a unicast stream of an
initiator also using BR/EDR stays active while it inquires for a third
host, or while it is discoverable and found by it.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 49 +++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 32b67f8700e5..64689a5b1c81 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1921,3 +1921,52 @@ def test_bap_broadcast_restart(hosts, restart_bluetoothd):
     source.expect(ACQUIRED)
 
     sync(sink)
+
+
+# The initiator also uses BR/EDR, e.g. a phone or computer streaming to
+# earbuds while discovering or being discovered by other devices
+DUAL_BAP_CONF = BAP_CONF.replace("ControllerMode = le\n", "")
+
+dual_host_config = host_config(
+    [Bluetoothd(conf=DUAL_BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+)
+
+
+@dual_host_config
+@pytest.mark.parametrize("role", ["inquiry", "inquiry-scan"])
+def test_bap_unicast_inquiry(hosts, role):
+    from .test_gap import discoverable, scan
+
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    pair_le(host0, initiator, host1, acceptor)
+
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=2)
+
+    if role == "inquiry":
+        # While streaming, the initiator inquires for a discoverable host
+        discoverable(host2)
+        initiator.send("scan bredr\n")
+        expect_all(
+            initiator,
+            [
+                f"Controller {host0.bdaddr.upper()} Discovering: yes",
+                rf"NEW[^\r\n]*\] Device {host2.bdaddr.upper()}",
+            ],
+        )
+        initiator.send("scan off\n")
+    else:
+        # While streaming, the initiator is discoverable and found by a
+        # host inquiring for it
+        initiator.send("discoverable on\n")
+        expect_all(initiator, [f"Controller {host0.bdaddr.upper()} Discoverable: yes"])
+        other = scan(host2)
+        other.expect(rf"NEW[^\r\n]*\] Device {host0.bdaddr.upper()}")
+
+    for path in transports:
+        assert show_state(initiator, path) == "active"
-- 
2.56.1

