Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937140;
	b=PjVoI0GJfWEbu+ixWQleETMF7Xi2jwJcDwJ0Sil+58lH7H2jUu/qP26Mx7sUTYZDxEKX
	 l5E6hNS5hoYbarZQ1v43mkN2c1qXWiNzA9sbrPqKxaIK+JQytbldz0TKgwygEgue/+l9m
	 1yOusnzJgVhyVYAwpLVb7chsJBCjX6QMqHpMf2wx7oZ7hfhtq8oxEHTGaFk0J9KkiCuHx
	 eBMI/hnFl3heCePI32xZu/SxK7jw6xVxvjHj4FSNfTSRZCusV/RWxSEDOY2LgUsCULsh7
	 kbzcI3U7Sp9Bmk5KjgyTDzV66LlxaYkdochNqjyO6KzWk3PUgNDTe+NiPZYa6uT3PYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
	b=YatTLbdbtb4SAQUkHLr4oy68r7ebbDTbJL2HXjtJlULVNxRCsu0Oo6H+UlfIknY/WyhB
	 E5dDaSXZrpqKaweJTsP0ZfZpF6N9veLuXdjfp7VU2N0Di7y/tFxnWuY0XSoLIalvcBpEW
	 wGLNFFsbryp6o3M/9oBPpgUMpb7/+UtJf7SDdhbFF8w23gkScSvjalhW4Cey8566hZUdB
	 HXM4Ahg4UWGzvulC7hsc2Smbk47llZQf67PK7qOIQK0QqTXSNypEPqpLTAn20OX369K3u
	 Wz9wn0+oPJSuMS6qR9m455Gl+KvQjUh6WKxfMF+TAN8dyARxYeq0nPbsW8hHhzP2M4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i296/a0z";
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC75606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC75606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i296/a0z
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f04c29b1aaso119795e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937139; x=1797541939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
        b=i296/a0z4IexpOqD69P04UQ2pPrSDGK69bO8E+X1ifVOKOp+yXerPZ8G9PSLm6Fu0c
         6nxHMHQ+//ajWCzBjKgmHWYWbeps7xjhNhFeICFYDlaXQSir18IFpBd+kU0wm3Fi5KXy
         MNiTHMj6ILO1XHQLlrEclRm3iaKZmi0B9atLL33il218QkrTNNCKe2lyLpno6sk6WaIJ
         ZYxDa+jDjNQxGA1zo43/jCqY7KwH9rfFFxWVhvqGhf+e03YSBhtI3U3BRsHlmWXTuwtc
         JZil5sXq9L3mZIPcLCN6dgio+9s8gOzT31CmQeX9t0iPnEtyUTx1CYJ4mD5SYEmVz5wX
         oI1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937139; x=1797541939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q2zGQEoG0Msymrc6WM6h/4f4LHz8MQ2dYPjhmhNqVKg=;
        b=oPdZF0EzQNZ2VZlqi1KbUdn9AePALd+hrR6Wi+S2urvRWLkl719yReLU8Sv3YcK5lk
         qoUHd7S5yubYM+OO3VH0jrwjm6nzXZVeQrWXlajWiUrvGcaavNdhcA3Ws5RjAwVAJupR
         KC873H6GYXB3jivNeKGD7pYq4ol0DAOX4zc/Dm1FDRcb2xQVHgnopczDdDYO0ftL4CTU
         UwfoXjfcuws5zSNBAWmXC/75RBK9I9TAaW7iy+3D4TX2YrCFfQ/1chS1dNVL18j8ncHl
         BBZ7QJ93jdovEGhzfZGFxSZnlcfS/uCFKwLLbFf2LlnM0X1Ny4SKlsUv8KtpRdLhUZ7+
         IauQ==
X-Gm-Message-State: AB4q+uHWw2JYamnilL5Y0gTI3tsMuqADfpTgRiaF3dHRoarhLhOh1XN8
	Yl0yUYgULpKoAFv6DWxBWyclz8kr6swSX5fnxCaMGgfZJz3XNtNBuFvGGyoc/sEg
X-Gm-Gg: AZFdTZc0PrZBrBaKVH70ZEkOHDLvSIpt/+ubijZc9Mq99QbW5wEu7x03r5aC0vP269p
	AhmB3N0b2EEcjEtrrMj1ZUE5nAZjxTU5LYidGZbS7/Jqz5HKQWCs+1UsTfgnRc9TdZ/KXZBRVP4
	XMObLS8VPwS5MOQ1puH8VgyIO/lOLLrh4pV+jM3vlaTbUp1LmmwbEDTNvCtaaVwPdi6Wh7wVyB+
	kD24VCOcSsCOVne4AUl22h0vnag1+rsUVbUlgmIz3vq8Dh8h7W+nM6rxmiOXFOGa2FqvXugKmKp
	RpAqR5VofOTXTQ/1ImFK2+wVBwMiyWtOXCaviLbN0fUKfRLfQiD9SWf5oxy5UkDy0nmKfXNzZ57
	dY2v5LnESMIqx5pwmNJz78MGMrJ2Uht+6FknWg144QpAKs1AwI7WDsKd4seD2MJ6NMajh78Hkrx
	ysoM0NNVBGliYgkDCAsjh7lGt6oan9d3tdA8Cvzjrt3TqES193rADg4Q6VjK9mlQmYkSj89X6Dm
	hB3ePs88n9XLKUBRm5vmQU59pdx+JoQJrt8R1Ca7l57DxYIkeTeBfk9x0DVNGrIVh18Hlrmwaz7
	EQZd9Y36CZEaItK0pY/CNV6+DmuLtfVxWBLkTAT0O0LRAEIFJx25FakSAz44ZwUyJFdYycQ6vsM
	3HwPUIEtt3/yWORpcWsWdY25Vy606BAKCVKUM+jUO7GWxPHPEFh5yLcI=
X-Received: by 2002:a05:6122:ec7:b0:5f0:5058:ec8a with SMTP id 71dfb90a1353d-5f0676510b9mr688731e0c.15.1796937139488;
        Thu, 10 Dec 2026 13:12:19 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.18
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 26/39] doc/functional-bap: Document voice, mouse and power cycle test cases
Date: Thu, 10 Dec 2026 16:11:34 -0500
Message-ID: <20261210211148.3821870-27-luiz.dentz@gmail.com>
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

Describe test_bap_unicast_hog running with a voice stream and a mouse
as well, and a unicast stream re-established after the initiator power
cycles its adapter.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 62 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 52 insertions(+), 10 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index b355a12d38a0..9d522bc7bc56 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -238,32 +238,74 @@ while it also scans for and pairs with a HoG keyboard, as in
 host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
 the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
 
-test_bap_unicast_hog
---------------------
+test_bap_unicast_hog[keyboard|mouse-music|voice]
+-------------------------------------------------
 
-:Setup: As above.
+:Setup: As above, with either stream:
+
+	``music``
+		``client/scripts/bap-source-lc3.bt`` on the initiator and
+		``bap-sink-lc3.bt`` on the acceptor: stereo music on two CIS.
+
+	``voice``
+		``client/scripts/bap-duplex-lc3.bt`` on both: a voice call on
+		a single bidirectional CIS, see `DUPLEX UNICAST`_.
+
+	and either HID device on host2: ``client/scripts/hog-device.bt``,
+	a keyboard, or ``hog-mouse.bt``, a mouse, see **functional-hog(7)**.
 
 :Steps:
-	1. Pair the initiator with the acceptor, and acquire both
-	   transports, as in test_bap_unicast_transport_acquire.
-	2. host2: start `bluetoothctl` with ``client/scripts/hog-device.bt``.
+	1. Pair the initiator with the acceptor, and acquire all the
+	   transports of the initiator.
+	2. host2: start `bluetoothctl` with the HID device script.
 	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
 	   while streaming.
 	4. Initiator: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
-	5. host2: notify the keyboard reports of test_hog[no-sci].
-	6. Initiator: ``transport.show <transport>`` for both transports.
+	5. host2: notify the reports of the keyboard, or of the mouse, see
+	   **functional-hog(7)**.
+	6. Initiator: ``transport.show <transport>`` for each transport.
 
 :Expected:
-	1. Both transports move to ``State: active``.
+	1. ``Acquire successful`` once per CIS, and all the transports move
+	   to ``State: active``.
 	2. ``Application registered`` on host2.
 	3. ``Pairing successful`` and ``ServicesResolved: yes``.
 	4. ``Notify started``.
 	5. Each report is notified to the initiator, in order.
-	6. Both transports are still ``State: active``.
+	6. All the transports are still ``State: active``.
 
 :Notes: Checks scanning, connecting a second device and HID traffic
 	run alongside an established CIS stream without disturbing it.
 
+test_bap_unicast_power_cycle
+----------------------------
+
+:Setup: As in `UNICAST`_, with the transports already created.
+
+:Steps:
+	1. Initiator: ``transport.acquire`` for both transports.
+	2. Initiator: ``power off``.
+	3. Initiator: ``power on``.
+	4. Initiator: ``transport.acquire`` for both transports again.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. ``Controller <initiator bdaddr> Powered: no``, the transports are
+	   removed, and ``Device <initiator bdaddr> Connected: no`` on the
+	   acceptor.
+	3. ``Powered: yes``, then the initiator connects to the acceptor on
+	   its own, as it is bonded and still advertising, and the
+	   transports are created again.
+	4. Both transports move to ``State: active``.
+
+:Notes: The acceptor, which is also connecting to the initiator it is
+	bonded with, does not act as client once reconnected, as the
+	connection is initiated by the initiator.
+
+	Turning the adapter off is done with ``power off``, i.e.
+	through the mgmt interface rather than **rfkill(8)**, as the
+	emulated controllers cannot be blocked.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

