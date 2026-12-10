Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921420;
	b=K65j+x/VmOYurec7aafY8ooeW4YMAI21VEHu9PQJKF5WHnvUImxmzuLrv/8UcVlJPN0c
	 qLohy2Yu8tJ8i+W7bgs1uJ5jam4OsxJGNP6z55EqOeU7QNzXqz0MbhPB0+dZM25uRCXCs
	 0sXi/S3xwCGdlmwxJ927AXnW4WcOPVoyrSBUA4DvrjY7eRLU+0bX2XeqXEVwy1rmBZylD
	 QX/K9NL4i47Vouc1n4jYGfZwYxl3+P/HLywc6k43FssLwnM4LzSTOWbUUFzEY+STcCoiV
	 7plNPbSKFwRjRzR9F2dj6cbFJB0nG4hWp9BvghqvIHhZ7ZiNq6RuJKbqnRBGHnhwhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
	b=Gf5QJeFpup0XdLCd7cA+soqjXpbL65jkMw2WSYwoK+2IgnMkwVKkhM8KNTjwoB3CyOHx
	 epMDiRk8ffeVjWstRq6rMXzsde1vSNN19rYHGCcellHgET/xKbznCMLsqpbVNapRFlG/Q
	 ehstJAAVcc5QmDQyMXBXC4jUl5NDA+Hw2vv4zT66yqUO2lM0WIhpV5Xu893Nvq+XWXezW
	 UnpJn722w7vx7qoaI4XQeQZw9Swl6y0zRJLXUnDe35YzMUzZwjJQNGQKl1jyNWzaqoIpc
	 gMFUe+ZEFaw8vqAYsaUtc7vFeC1ODcdguNTfHmEyODioeCH0gBeH5JpTOuP7F9BiCtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTa8xMNL;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF68D606A33E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF68D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTa8xMNL
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-74ab99038afso52235137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921419; x=1797526219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=pTa8xMNLG4i7z68KyS/Ccx9Xx6DavPozMKXD51yuymwxU/ceDWMGjNjvabWkWBurRX
         3CPMUSyXyqyqSlqYSSFy/BR2f04crV00/dsIxMxK7+faSsSgNWqkzorr5ISHHU/OzS+T
         RzivXhBH/W5hsXAh7Hqhrt0brjbb15MCM/AdMXBe6qVsrer3KUoFZWBb1UCPcv/nqbiJ
         PxXzu9vxOYVFVY2dUq6c+aJUbVg9RLTxCwVuU+OT88sV2ksCSJ43vFuzgPV73a+v+lEk
         GsvjSYQoO46vNxFLjbS0pTqj8B3SfFZdeL+cc5JnjH6yymkHn34XQCjOYaTAUELOPPA6
         IWdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921419; x=1797526219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=gMJLRQrkXvceauHqg7Re3RAc879SBrlmmXSqPeY2zG//h5CGzVfQTdc3+eMGgIaTd0
         TPFncSg/CaW3GVnXMEDSCa2ekGgBXX0/4tIWwvxjHqSOG+/xcDP7yqYfOgyFkdB4V5FF
         BOcFBN99XidF8E+6esDkoT9Mcxfddh7YjmPl+GzvhPn6hegInaKziG0VtGcraL7EnpmI
         IS54U4fxFUrUjJ9no4q1cWFAtzQpx8efmUvQt2Rk8HqjOE7U+hy4gEOmU9e2NVMrWYCU
         0O6cmdNMB0OUEo2OYFnl4tvLSelAP89UxrBlJhmjQR963IpA0SPWdAAdL19JwHdZCr3v
         mYJA==
X-Gm-Message-State: AB4q+uHtsdJ9Rf6sUJjSKBZvI4E0tmnboDdNAsfhGg/t9h1B0yzkjbf8
	YxDhx/dYotN7zZlABe9L3GpjtrHrrl2VXprP4gvbRCzq6/0iDtaDzdLxun70Hk9j
X-Gm-Gg: AZFdTZdUsBzVuNzKwsYg6yVIQO2t5zP6HjSJKcNvSopuhr7I2VKOE6B4yvy8Y2zqUic
	6UDDcjn06gDecDjqvgi8BuZufuyC7nTQiCP1iBcKeDF/DmNM2tnTajY4RgIz8Z4fxorOKeASaaK
	E/NzBdqxVT3L95tt6yWJcYaBRqwk6hOqF1qWI7PWQ80w8R/BF3SEotgKsGH0geIvAOL8te4hYZI
	72TsEjpwmPQCIu4LWAN+t6MjIRS+6eFgPG/7t3m/SBcwMkhXN7F1Ht/5JvgcwRD7U2j5+xIEt1O
	dgje8S/+wzhpKsI2uArvM/fYRkM+aynsaFsy+UKnz3FlFhTj0xQwKbFfxB5lcbc4WU6sJJZSD94
	veeVZVJ3mHCFFFw4/1TcRXoqXLp+P5Gm+wjnKR1YZmgAF3psikst4bfVIGdXuzLtYJHkUHEO21L
	5Ig/FENcUb9Z0jyfrbB5DKIrQ6N6UqKlqumJ7zuG2xbO4V07bN+65lzIVeqcE7aanxX1nc6J/ZN
	TM9UtgHgM/h74oAs6BTuYTw4TvWqD/imYEbVIPcaUxgPvuTcb44o68cyfrOkT+qtDKkXj/vASFS
	CN4uwa7ahegntferi16r4LZxLcULRyYaMS0XHMmmz8OgwquY6nwZZ3/Q/BP4Vi3sBSJ3yS0GOIP
	QVRhafUjJx9Cs9FalH7Kn0qt3HWHvlJs/i4lHoorA5NBPhmRKSaoCIUs=
X-Received: by 2002:a05:6102:6888:b0:7db:dd6:36d7 with SMTP id ada2fe7eead31-7db48f95718mr4071094137.23.1796921418575;
        Thu, 10 Dec 2026 08:50:18 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.17
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:18 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 05/39] doc/functional-bap: Document discovery and disconnection test cases
Date: Thu, 10 Dec 2026 11:49:29 -0500
Message-ID: <20261210165003.3579200-6-luiz.dentz@gmail.com>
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

