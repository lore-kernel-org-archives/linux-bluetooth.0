Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937123;
	b=g/9/OepNojBKPQ1ryHTYO/fe4PhRVI5kR5IPQir768i4kMHo5EjFD7cC5xUzq5Zwjsdh
	 BVswJuKLGNY+mP7KLW4PdJD91htfbFuj59CtECPe52D1pjq8HsEJBR0p6WMBoaQUYqZkX
	 bfQYUaDEhDLQQeLU5LLEqr9cUlz9yJp6x++PXbxRy8L4EqEBkrvIB/YB/tnt3JOYgN5FR
	 X48i2yp2kco2bDXclVCCFGFlHMKyXAGgv3ed4I42m9wr7GOf/QirBXqOeQPig0Fp+6WTP
	 Cel9hfYg1XEEG/rpVEeEv1tfEFFSFncv06Y8zAwkA4nBpRqzC6gdyVPreAc27O+ulNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
	b=psDX0g7H6MvwWcCpbdyg8WIf0TPKgN44Cv4iNHVKB4Q9n3SRC9H9FtYZQrO8xvjd6bIq
	 QQMUShuCinhOqngCxmc/bThgnXN3WspOIKYLiP0KDYgwX44ByNmnE5Rc+e5Z+OF3l6gwl
	 fvBDiT+vmOwkMZHQvtZsNEHjkKnoSvlxW5E0XcUbrjUUP3fNOO/h5gQ/SiEKm/z7/zGvp
	 pw3vqKw+mRom0oks97VIV5zwmqw/MOtpRbL4QeQkExM7XHIFC1uU3p7b4E1Cn+9x/gT5C
	 figCrSG6idfrIjoAdUlZWoGXtvb0En2FwOrfezvKqJnJmmMacwPzeGYXhDNB3WAtlZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dr9VYK/i";
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE3F606A334
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE3F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr9VYK/i
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f03f549e15so139508e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937122; x=1797541922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=Dr9VYK/i7tKyszTbG1MGl0Ajfx9rXGZU9yTkOksAaDyCmSNJUduTULHM0fZ8nZQ2fR
         GDXBNsmgxi+hUR+BMLkvuB5EIMzB5/g/7LqXMykEIXNI/A8++mfKcnBXtx41H17aq47O
         0+EDIlVRJH1E1WOPFTeXh/KMHa8lXYR14MxZr1ALuTbEgdgTU9uWxrkbTdLfRZCNyAWb
         XXSK5ZSINekIq+NG6BZRdOyQC5Bi/TGmFNQv8CKR1fJ9IHMFMCRV2nrFCCMpTWR7X2Zn
         CfFf2SKDKGOqh3hFlMUwTYukNeB2rBluKUxOWYdhrQQJzK4dwsIzBwLWmQ62fS4iPPjR
         h+Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937122; x=1797541922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=OKf/Y8ZD+qjk5YbGbrJ+naueM+ewMUVwyZPU9A8BGKJDTTyrbE4cs/WdyKw+EYt/qH
         Lqr7oD1vRzA2HVaXy40jL2E88u/78Q+FDDiCF1w1WmWwtXC8qN7U8rjBvF6N/m/oSW+K
         rB1R2q7k7boHETeWIzOmVGE4ouI32MlVMPNY52gsdhAkzGrF4Jko7g7WMH/jlgQfI8z4
         p+LSZDzCRr/yG2txkzCvJCdGezervC9gAyXSe8SszkzwM7GfsyMKgJTsRzORpzVhN/Z9
         DzQfEN1OoWDSaMx6cY0u3AHVZjmFse2LGAirYrOelhyLHMOuIK78w4C3zt+gke6bZLVL
         eC8g==
X-Gm-Message-State: AB4q+uHf1Fvgdj75aCezj9sErcDhoTGZfzV6yKGA6D1loGM9bkHKRhGj
	HI9MWzLwulZ6bu/qa2j7gmEboVmoNtKhcpGpmLJKMf+aZ8d4TDBMhNdgK0IFMK5g
X-Gm-Gg: AZFdTZcw4bNemNJjTMtEpXbJaF86gSZ71TSHqkHXiYbyALWYFkZu+W0Bf5v8Ox2jaHg
	dmMOvVNSEdThgUWiv8MXXhtLuTDYO4LhOLXABWMvITWodDxwIZuFF6cjVUa2ZowioSUdUqQXrio
	OQ0yqlIwXT7Vg7iswWZLM17yN781lg81KG+T6kYH263UafHrg/dL3tbF9uqaz64ZSICsb5r8NkD
	ZM+feNwYSNMzhkGSKh1WqlENzw4NfnCiwA5WQfEsULkaADkuO5a1Ztio73VzNjSI+OwF1JVQJB+
	4MNEFxPQI+yKZVIYzFJAxQMBVZcudBwpwMAvnS3ghtvQiGcXcOmx0mRJln+PPcALFmyELHuNTYB
	0OM2WwOOCUmaTuywjyEC+MyvgHQGN024tWdr1pVLZ20jlA/33dsq+v8/wVQfiWLuTXs1ZYzdpTf
	PkWnTtNN6N3J4yA/MJime4xJutIgkSVJvhoBP4YkJqoZaFLJWeKpcewZ6grP7u5j3bXd0UMTcTy
	xvbx3Rgmz9ONPdimjoOmqTns4NBWJU7ZhtlStBU/2Zl+xAHH1aCMM2P6A5LbhKYPgNiLMRm+Llr
	V+otdKOnbcweItqZCLZDBF7lcOZw53WPwz/OOmKwlC36ihQhKd02CdlJA5B1QznctsEJR4GR52d
	RnZwA/bmAt3dltDNTTbV5DFN7XGSO7jsGvdyRcrZ3BnXGF2BEziXwS3k=
X-Received: by 2002:a05:6122:1b0d:b0:5f0:2897:6e96 with SMTP id 71dfb90a1353d-5f06761ed76mr728995e0c.19.1796937121979;
        Thu, 10 Dec 2026 13:12:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.01
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:01 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 05/39] doc/functional-bap: Document discovery and disconnection test cases
Date: Thu, 10 Dec 2026 16:11:13 -0500
Message-ID: <20261210211148.3821870-6-luiz.dentz@gmail.com>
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

