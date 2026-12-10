Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921434;
	b=p8cKJKjpSeNprcqMuEBwr/ZeN6b1/t3vlPMkbsVWuscIOz4AGpZ9+v09lfDg79GxuNDi
	 f/DUqALTlzhLq/SqqYrjqEAQnZTtbQF7VSSlnPPmJojjOKK58ysNDFqzp3mbQAqwytoZt
	 hOezuwYzf/u4teadb7JuyL5cS6jVvFQ7SXZhn+0XG9WuwHQNG2zvxSesteLE5H2p3WGJm
	 r4sbrOLlp4jXn3wqyhE+LMN3yTvcJGSumdZ8oy470Sdz7a1sRE/l956g8/4SK3IhWNYOU
	 Vh0rGKGkO2w/MWXhZuL4O6DSQWbUP3XkksmquDIzfkbz8X5bnjOAx2+voRCbpeC6Wcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
	b=d6BkSW7IRePCx1gOeldAOcfojziPRgThhx9/LSiKjVBFx4TwobcnrMhRBjGQ+r8VTBh9
	 KDOvMCxyMrvcVc7xyKE6+6/l1Psaf53bwTvh82eGDHdKekY5QwnxCT5TO9PlPylEV/tF8
	 Nb4kSAlBpXryDnK5q5vcIoYeWMygSIROfSA10lf7nUsRyH5cyHx5dhXpAfohzVworixul
	 jSqDrZKkBjrzRhzYFGIkkknhtgKVumRC1GSA9h1+l31stUsB5662d1Ff3RHfbPbKa/Xre
	 ThKDoReSQ3x699KLTYIztGgneNmvnKbOFMZvhVVFuuLxHbhuJY5TZ/WOEkx7T9aIqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFhwehX0;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1867606A680
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1867606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFhwehX0
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f0462fc534so1495704e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921433; x=1797526233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=uFhwehX0VvIwoTAJYOZavrqIZpRu7KFaEFM4Cc8WPqoNgQSp/5C7tWk4JN5MD43GjU
         8+/kpCGBJShaSc8SBawEFXti+mTMayxogavlguSuV34/rhjvrkZKxwa14QioOCdFSlH9
         KFAkRwMcWxqCXxdbA2loBftP/wwTMlbTfyg140NPru+hDh+0pxUk33i2RN7cyVMNfRj3
         Hveq0xbFEHWcblJeFaBHUddFDI9KcpcOg+HQqRmxIvKe41LFDiSA6e0T5ImNjjxjBnbz
         sSfukQrYeEiOcPeuyRqFZahq/iXTs2OR0nkamTgS/2jPG/U8eT21D33sfs38de0Hnp1T
         RbOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921433; x=1797526233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=D8Qejax3uK+lOnClPWao1IvAbrqe4Qk1GWrhzA+CbXbiJ4G9GZ8tW2lhf6TqsEbBEt
         AZQZ8Q6zqzDc6qpkaLR4Ryd3VlwaRHDb8ZByoR3FPQvTQ7gED52v1ngPqTOSg9z9RatF
         /KGAWZGRSkezvIeC3tgi2UJWEmigA+A1PPOxvsvVWJj9j4LKUA/41MzjZyFOX1cQbiVd
         ShFbHu9nTC9Ah+L7RYSX5GJEa3SpIHe84xqvoM9EaVqOwgkQTalG2M/0ZZjNWn1G6FP0
         lAWLDAE5IQ5Liscvchs8w1Z4H8KoCis3KjF3K3G/Vpdtye9O9rM1ZjLAsbWsRyfFIZQT
         g3dg==
X-Gm-Message-State: AB4q+uFmlyZ9UQbH3zhQAZMS1LD6KEe5vilVRayzc2Z8zVeZ4XdTvhcC
	BotOLuSCt+Zypijs6zmCF14XdsotTUui4FGGI0PPhZLvyECedXAGjSVq/IZ4IB9n
X-Gm-Gg: AZFdTZebn6NJyxoz472aH6GtuVF+QEwlZt/LDU29ZficJ2xGrobbTOQLNm46T3i+0cZ
	T+Ejj3hNjdEi7R0+7mD3li88K3Z35WHG01ohmjpplgEUrUE/PvfcMFfpZ4f84r/yEwSydYQTtJz
	TOHhUrOsWckbS/ZBLMS3UvySVfysc1Tx8yWWXuwN20tvw6FBryCcrIxZUfvJ1KD6fn8HOfimVlp
	zSPccMjBTRyGIEgPRZk4Pjec/CZWyKkqNNlQorRNL6jK42TZWnZTBiCMr7IxWWmm5lFZmN6U6vy
	+g9pifzPO1AcCPRe/EN7ohBeyzpIm4kvc29JcEXCYcNSDjakchUfxopGF7dr4gCoeX58ohqUVvG
	GZ6hetWpg1DBi1PvP3ZEbxCiQOw3lkTnELg3mGyZPM1R9Jz5juAg5xOqRk4R5XXrAZf4xvdw2zk
	cQRnPwA/QaFTZ9nwz0T81ykcbXZTKs+3rlOwhVaJ20FxcAwJ0iuxVMy88P6xeTB6SgFGGsQrs/f
	ezP/jjzo3QagIDiuGeu3EtMJ0vbukey4r8lRWlrEz0E9vdhBCYrjyKINe3pMcbiRq/RCLz9xN6b
	ncK219ncNPwLjoOYFp81IfwommlpKf8qy41/HvDtls2zaq7WNJaysJcME0R6dTgCqEAGD18WbEU
	BCr0kmKT5vw7ddwqrexHTth3xsKIXiWx3+GWiMkmSU4YzCc6ACyh4X3k=
X-Received: by 2002:a05:6122:4b13:b0:5f0:4bd9:7f20 with SMTP id 71dfb90a1353d-5f06736f3dbmr15644e0c.0.1796921432788;
        Thu, 10 Dec 2026 08:50:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 20/39] doc/functional-bap: Document unicast with HID test case
Date: Thu, 10 Dec 2026 11:49:44 -0500
Message-ID: <20261210165003.3579200-21-luiz.dentz@gmail.com>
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

Describe streaming to an acceptor while the initiator scans for, pairs
with and receives reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 52 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 7d3bef9532a1..b355a12d38a0 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -212,6 +212,58 @@ test_bap_unicast_disconnect_initiator
 
 :Expected: As for test_bap_unicast_disconnect_acceptor.
 
+UNICAST WITH HID
+================
+
+Three hosts: an initiator streaming to an acceptor, as in `UNICAST`_,
+while it also scans for and pairs with a HoG keyboard, as in
+**functional-hog(7)**:
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1                  |
+	| initiator, HID host    | --------------> | acceptor               |
+	| bap-source-lc3.bt      |  CIS 0, CIS 1   | bap-sink-lc3.bt        |
+	|                        | ==============> |                        |
+	|                        |                 +------------------------+
+	|                        |      LE ACL     +------------------------+
+	|                        | --------------> | host2                  |
+	|                        |   GATT (HIDS)   | HID device             |
+	|                        | <============== | hog-device.bt          |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> data flows towards
+
+host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
+the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
+
+test_bap_unicast_hog
+--------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Pair the initiator with the acceptor, and acquire both
+	   transports, as in test_bap_unicast_transport_acquire.
+	2. host2: start `bluetoothctl` with ``client/scripts/hog-device.bt``.
+	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
+	   while streaming.
+	4. Initiator: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	5. host2: notify the keyboard reports of test_hog[no-sci].
+	6. Initiator: ``transport.show <transport>`` for both transports.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. ``Application registered`` on host2.
+	3. ``Pairing successful`` and ``ServicesResolved: yes``.
+	4. ``Notify started``.
+	5. Each report is notified to the initiator, in order.
+	6. Both transports are still ``State: active``.
+
+:Notes: Checks scanning, connecting a second device and HID traffic
+	run alongside an established CIS stream without disturbing it.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

