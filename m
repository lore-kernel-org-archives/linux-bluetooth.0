Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269590;
	b=Mf2dBOx5IIKnKHaQ5XQDESEheHLP3hl8+LwZpmzwQa3laWLfb89mwItDDPIiSG2z04KZ
	 BRCQmNbsf/fH4+6YLRHmPk5o495W8cULEpuFH+D44LH189IQB9RXX2H9B75klyMAGOd0U
	 ZgNsYsJMY8Rw6PdJSbdhfgEt+MFH7ki93+c5cibULDp5YsjgHs0XiuEOHC3BSZrzUaHwO
	 bYRlmiyxfRic2IxCDiX49OLRV2mhkRfWlEiyzqERpHVyrdhe60OdqQJhj7kvvN22gbRec
	 fdZqvt7bBkV7PvtEgq9TC7ajPh/OSZwXDTw+jyft2Qc8uSgu3ZYBtA0X5IyM6MWDXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
	b=TyK3+pZarmP6N5gKn6Hh8z8Hzkxz+gbok/DKZPDAEyrLJqSInuVddkBD8i+aWgfpKVNF
	 cMA25TYLX6mny5oUdsGZ0Atpg3E/9iHA5VdXp6TZ9yQPRYZqYLMt7ACbneGo4mY4rUyk+
	 /nI98UHyOHqZN7AK04adfX6op7ARGCw+m9A2+upIyreqta9vnKZWr7krDRcUFxtUD6WI7
	 sZilHPEWWVZnF7b9BwKDQEy68Zz6o46TH7fg/ESwJTBYcmF1Y9tX7Eu16wwx3xYbvKBsM
	 7RgzqYyOGbk4Fo0LCoktqPY94V9z4XxsPtQnd3wKj7MfSPT91VfcsY12nWRNlNlgMyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r7ozyCT/";
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E90D606A32F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E90D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7ozyCT/
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2b25786d9so2016711137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269589; x=1797874389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=r7ozyCT/Or1ggRObiHZr8RYWO6Lrv3PK//UYRW+5O6LNM0IuC00980a+1nshRf7Avm
         rT10SDGCcjdgUczjVnprSntCR0BLLVZdON2rrV3HTgkHdxyxN6wQY7YfUDbYXEUZ3kXi
         JRgL/gSyii3FykCTtkl8e21XOvACkDodoSYVuc/par+jNwITR3FBrymSiqo/7EjNfjbt
         nEYZnGr3jU6VaWU4mntPiyiWfTJq1fFosjfXYSFZEgOhstbTPIROfgJw7f5rSoxP5xxz
         /t6dI3q0ECiCuoXWPAUtQUpMQNgFGftBPtSK4D+GtaVrpRy8Eai5eoD0aIfu4JL+xg6E
         5sDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269589; x=1797874389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=WVuaikBTc4r/m5nSxQi/XfXuednzVAWS+dWwA6dmK244D1MObJSUH7Y+0q6K3X8I4i
         tVxiGXao6Kc8w2z7m+B9Jp+bMLPLIbJjhCqLQrqhD1AS9C78MOM3U/PZkcH7Tgtg2mY0
         J2R9rhvdbGYKgsM0xmSSRG9FyuI8KCo/VXFwEkQCWb4PRz9Pgc1bEbM+qFXWzXbZx17n
         uk/cjygWnl+G9iNZY3bWpxxMaa2t1Z8WjPlM2fQaUvEhDdm/mVm/5BPa+Hjhnv4Dye4h
         QCR8zhg5gjqyqCEEplejOz5rtstmuTze/AwpbkAdwrX1TS+Zy2pZ3OPMa+g5jfxHejf4
         yhIA==
X-Gm-Message-State: AB4q+uFbDFf+2//It/IjCiSSx8kQuKr1/VvqUbiBZrgORX90HWdSlfRA
	w9iP+0lNhDQ47LRGP9U0dwOc4XVo9zamuFfg6xxtrwb8kdh99q9ZAzO+A6O1I9Fg
X-Gm-Gg: AZFdTZdOuRsIxDW/VnGYMtRkLpmrVF+RCn9kFAkSf1QQT8/D42aOKJ4ZmxNAiO/PGZZ
	nI5v/Ek4uVAjjeu+npSzzEbJ6ijS7jtrdVwfwRZ63Fw8pSy2lqZFucVjyD1j1FcsZNauBr/P2YT
	wTbedhFwao0YhbFby1SYPdgqPT+QJI6vBCzb3kKtyh3YSkQzHminV2/LrcAry7yi54WfdpuuAGb
	HO07ornJAJ8DUGSY7fRpLtKEfPkcuU3CNR1949gxYsDTC+OfY32a7QHxvd3HtIglz3WdBQPm4E5
	Jnnm9BD3SS4JSOrTmA8BWTb3/OPrLhTfOiL/JE6L8pyQNL1EVdjUd2vgnt2XIkz1CrC5yhIYQfw
	p3YoA5Dy2aqe+1TjQWXMduQLQ/bctg12oaH+LGX53bBu52Xp2o+KWJsgalwQj15ZmZjY/HDofvD
	hqOuszwROnNgvznN3/EtRKv8I3jxrN7XwPCKmyxnAEmRp0FklMSY433afuAWD2fgn/qZjMGsWyw
	zBlZOE1vsMd6lk3n1L9X8lr5UMLr9mCGV956bnb8248YrmcW6TucTJsXVtAYG1sN9EFxCX6vOIM
	EkSXwZixTjjbj2skPvAjo9/elVQHJUCPNU7Kbm+FXjIkxlkWsxwnLJGIZwKE0CO0Esb5jSC4cNH
	GTEGV3OgFgss/U5KBRLdLRGex4TvlCeoFhofrqT84SMWD2YmN5T5snWs=
X-Received: by 2002:a05:6102:2ad0:b0:7d5:c1e0:2482 with SMTP id ada2fe7eead31-7db8df36b63mr3887725137.11.1797269589265;
        Mon, 14 Dec 2026 09:33:09 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 05/39] doc/functional-bap: Document discovery and disconnection test cases
Date: Mon, 14 Dec 2026 12:32:20 -0500
Message-ID: <20261214173255.1070867-6-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Describe discovering an acceptor and its audio services, the link
dropped by either side and reconnected without pairing again, and one
member of a coordinated set disconnecting and coming back.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 78 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 133ca07daf0f..ca00b41ea290 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -157,6 +157,61 @@ test_bap_unicast_reconfigure_metadata[empty|media]
 	streams; it does not exercise microphone streams or simultaneous
 	playback and capture.
 
+test_bap_unicast_discover
+-------------------------
+
+:Setup: As above, before pairing.
+
+:Steps:
+	1. Start `bluetoothctl` with the scripts on both hosts.
+	2. Acceptor: ``advertise on``.
+	3. Initiator: ``scan on``, then ``info <acceptor bdaddr>`` once
+	   the acceptor is found.
+	4. Initiator: ``pair <acceptor bdaddr>``, then
+	   ``info <acceptor bdaddr>`` once the services are resolved.
+
+:Expected:
+	1. ``Device <acceptor bdaddr>`` is reported on the initiator, and
+	   ``info`` reports it neither paired nor connected.
+	2. ``Pairing successful`` and ``ServicesResolved: yes``, then
+	   ``info`` reports ``Bonded: yes`` and lists Published Audio
+	   Capabilities (``00001850-0000-1000-8000-00805f9b34fb``) and
+	   Audio Stream Control (``0000184e-0000-1000-8000-00805f9b34fb``)
+	   in the UUIDs.
+
+test_bap_unicast_disconnect_acceptor
+------------------------------------
+
+:Setup: As above, with the transports already created.
+
+:Steps:
+	1. Acceptor: ``disconnect <initiator bdaddr>``.
+	2. Initiator: ``connect <acceptor bdaddr>``, the acceptor still
+	   advertising.
+
+:Expected:
+	1. ``Connected: no`` is reported on both hosts, and the
+	   transports are removed on both of them.
+	2. ``Connection successful`` on the initiator, the acceptor is
+	   still bonded, and one transport per location is created again on
+	   both hosts, without pairing again.
+
+:Notes: The disconnection is initiated by the acceptor, as when a
+	headset is turned off or moves out of range, unlike the release of
+	the streams by the initiator covered by the tests above.
+
+test_bap_unicast_disconnect_initiator
+-------------------------------------
+
+:Setup: As above, with the transports already created.
+
+:Steps:
+	1. Initiator: ``disconnect <acceptor bdaddr>``.
+	2. Initiator: ``connect <acceptor bdaddr>``, the acceptor still
+	   advertising.
+
+:Expected: As for test_bap_unicast_disconnect_acceptor.
+
 DUPLEX UNICAST
 ==============
 
@@ -805,6 +860,29 @@ test_bap_unicast_set_transport_acquire
 	transports of both members have to be acquired: acquiring only
 	one leaves the group incomplete and no CIS is created at all.
 
+test_bap_unicast_set_disconnect
+-------------------------------
+
+:Setup: As above, with the transports already created.
+
+:Steps:
+	1. Right member: ``disconnect <initiator bdaddr>``.
+	2. Initiator: ``transport.list``.
+	3. Initiator: ``connect <right member bdaddr>``, the right member
+	   still advertising.
+
+:Expected:
+	1. ``Connected: no`` is reported on the initiator for the right
+	   member only, and its transport is removed.
+	2. The transport of the left member is still listed.
+	3. ``Connection successful``, its transport is created again, and
+	   ``info <right member bdaddr>`` still reports it as part of the
+	   set with ``Sets.Key``.
+
+:Notes: Checks a member of a coordinated set can leave and come back
+	without the rest of the set being affected, as when one earbud is
+	put back in its case.
+
 TRUE WIRELESS BROADCAST ASSISTANT
 =================================
 
-- 
2.56.1

