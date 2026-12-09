Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849453;
	b=S8eENObxS6hv7XFjs+PXlV39Gj7YK1KL8ZFPEX5GadWZa0CbUifoo3uD8urXxi7C7Ynq
	 cn1CNSsCel2A0LZLVMWdFUvFlKs1z+zEShNwuQFIjbh2pvWgJUt4DHiqYN/KZ3uVL91Mo
	 VlKT+7HiWiwVY+iJ1CqdFRkVo2KBk5xj0IsjLRE6TlRTE91eyIb8G1vNYJIozY5jExwKr
	 luTAGHe+kETfkElWgjUwWNJB458iAYH6Qv4Oe42DHGkdEl/xg14oRQXzt7862KugMzBas
	 95LPd7zgW1xjoJ2l6/7lKkfxTDNDP1slBgIVfT/+m9zbTHUM2Gebcg6GQirePwaxrHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
	b=4DOLdtSfA3zy1wz32LxcaKgbJFVz7nv6+i8B/2bUeUVhjOduW573VTWVyhvKq5mAJUxS
	 JpkrcJ5ec0kSfK1MqlipSiG++D+2+h861/thW2Zi7SuvII/J68i/VNOonQ4yA6xqpqxRo
	 KAxkR0lEqozImI8/q0PBc2Zy9YjYAw9VfyurFwZIlvpvY6xipqK6h+bD+9WP3dVmjrIRI
	 3ikAIL5saWFsIjwHUzs2fw4vSWTrz7++grKwEJV070Clzl8sUzF1Sdl+/jYUpj4dvah++
	 hbcZJxRvVkaJXXsgscHneYc0cETMX0H60sIHjeRcbfDK9Sb8VJY9D9Hup11bs3YITYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHmJewxZ;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF11606A32A
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF11606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHmJewxZ
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db1ef651e3so815255137.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849452; x=1797454252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=dHmJewxZTeQ9m9BUtyx2X1wV9wRNA1GouYJr9bp/1Dahh42HUbErq4YRsDECM2L832
         RmHAthGvK3fUTqtL+vV55XfRLfKe9xXADphsDn1wTXFwlDaQO2Hr5EOSn5kcMOnHKlIY
         dFc0RepKZrY0jQiHgJyYuEVHvJGBJRraa2dV+6qe53ApNNzfWHZddTmdyg0pFsHeG1nB
         uY4lnOp8qAP1s4EXQxL1UIizzsl1d72e6qRMRsxeEojwnkUpwcB5kkaGgxs0LpdFXPNs
         11wn6NVVvwtBpEB4+rY29alfB7I+9IKAYcYQdE/EncztpsjM8KU6PjC5TPemXfiqg3sf
         XWOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849452; x=1797454252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LxFZVKgKyRWmJ24YkAhibuQOxHv5o/ymyv/lwXjr1DA=;
        b=b0q9XFta9510WviZK/Ngb+skKz+ZXUZ1yVSp7X3EUvgWgQYJq2S7RhIO6AVvVomtcm
         /flxl1KC6xz8Nqrsz6wOdHn/wxdhrvvzy2kWMQW7UKf7Pn5HUW99L6O9t4k0l+PO1Klk
         SFhrnmU4bcPqnVMM5mE6G1jLvw1v9qqlispM4U3ip6kT+Wm6LZkUV0AbWLpuze9AlNaS
         cvCuA/tnFITOyT4VYStIcCF6FOExqLkPvwVPP+m+qF+8Ls8cmGom8LtdDrx/kpyw+1Qo
         xDKjMl5Yodo/63RKxwdeXuORRG802vmLFSqD9eOwtQLSt0DT2SFngP5KHXUPp+vXLbX2
         bsQA==
X-Gm-Message-State: AB4q+uGDf+QK6pqAmWBMAXVB4KatYwiLA/oLmGc9mj12OOcdeql9abGS
	wwzfbpFOkpgZq04XjDgkttROgH0MuD5isyCxV0Tr6mJ5tLDb8jknk90F6IX+Aw==
X-Gm-Gg: AZFdTZfKkKvai8hAzczaJTcbbKyZhia1lFsOz1OJv8CAHikhZ+ACLjaFpP8er3gL8PG
	IZemIvOPCKDQQjb0jft8MeFOnBI/plNCLBtvkWgqHkHUUuaocXRNqh8IdTZSrT6/dg4XYN4sogr
	O9JGts+O6D0KIR9C2dmUYARMFqlV46Pps2ViEW8Wo6/LL4OJ710ba9pFxieXBqRYNbK7SDY5ROt
	Vm9aJg2x30QgFdArMX5ANTUpzsIP36P84Fp5sIEe8iiiOpGzw9i6OIlV7ujDx2pxXbHaVCZ9Oll
	E1CWFyqGndUm/vzPZOmnbDCuypzHDBWRaQPkE11D/7oRWhYsuhbumpTjQ+2PM8mYgE8AEJtYsiB
	mrQ437mNviKMlNS9W2LA+Pfg7TfRxl4mAb4+nW9yiuJcEDf/pkYgmzJtZFtaTaEqlqKTP3JNBhV
	ntOZEkzuoUhqIwGqsz5nJnWcq0ZhOy3V2p3OO3zsOFUB9VlUGbSYxssOymW288kfZRc8tS+2T3o
	XllR2K6HwWxrj8fpoIV5DpjvfWFcTmuU2Qya+a4obwKVkOg1GmBkxXemuTR3Uwqc4yVNqWzJPc7
	qOmxBlNgE1BpKeEnI6dCWLjvddJkJndrAkxH/B4RT+jr5IWTCQSTR0RrzeJMmX3A6/YmtsUKfoy
	Nq+vjBD9Ws35mW7w79v0vj7/oCcCeNIMHyRGLgemtPpxrkemAM9F3jBo=
X-Received: by 2002:a05:6102:5241:b0:7db:320c:653c with SMTP id ada2fe7eead31-7db48fd3848mr2033003137.21.1796849451919;
        Wed, 09 Dec 2026 12:50:51 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 05/17] doc/functional-bap: Document discovery and disconnection test cases
Date: Wed,  9 Dec 2026 15:50:25 -0500
Message-ID: <20261209205037.3312681-6-luiz.dentz@gmail.com>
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

