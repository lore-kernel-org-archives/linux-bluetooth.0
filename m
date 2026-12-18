Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612268;
	b=M6X6tpw8mdUxvo42OBnAqH2zvzA6Immgy4MSQ7L7EbLhhP/X0eMfCYp1k0zB4KAoy9aY
	 /Rxg8ryUU2VOPhd1aOF6R/vGE27+qCHERhmjH19P5kvGgqe4+yg+BjrRFIx3LJqlAVaCm
	 RhH8FZLbZ3O1bkP7CFX4rZfztXe7fvm4MbrdWjyfvombdqlnzOZL8qeRI9gp3vT3LTxKU
	 BHYpBaPwO9f4oU+NdQ+ppKoxWLRD5ly+JxHRbOv/15qxgTH3UyN0cbAQjuimB2eEbCAAY
	 G7BbI02EEcI9EuCRB5+Q2rdUvTk5dwesvD2q8/fIMl1ZSUFI63e5GSC2hVQDWORDnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsLjF/bn8nTyudH6wWozdqyyk9GrR0MPLQL3Wzc4gog=;
	b=P0DBW1gaqhWs7y+UxhHQ2+zTSsL2J3kdiSUw4RGr1m4dyVB1lZEsHE+JxplfQ36vy3yo
	 zUcYw0ZPvgg9h/3ohZgNudWbwM6YCmyk7RdGN985hgGXUO49T3GjodVonMWnFDyJh5Vfo
	 pkPzUQEHv38Kx9FHykWKwScEI/wiHLt4zbz6kacDvtS3tnePVS1N+DibRF2Wh2FUNQKK3
	 jKEc5r7d9eD7PAG4FdCVwOSk/oHqVtJxjw/Lhm3t9v7eQXmuAAZGg7xIzgrPcskLJROyS
	 E9vnb5JkPSROJK3JL+WgIv8je2PgqjxvQphctJ4VGERCAKOPG1cVH6aK73tNj2MK1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfC7Y0VS;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E05606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E05606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfC7Y0VS
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-77bf892b496so601324137.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 08:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612267; x=1798217067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IsLjF/bn8nTyudH6wWozdqyyk9GrR0MPLQL3Wzc4gog=;
        b=gfC7Y0VS/WHTyXZAFdc9vBj1UsTRqQmGMtJo1Lh6i93lEQvOCyevza3BZXNOl6Y3s8
         NJK85jjXkrIL/8L+sS0D071USNbl1KVHUspCQSExc/syG0sSzQL9cYVRk0tpGNebS8PE
         IINahsK6yJz0G6dkXmVGfZZ8cmuXJ6d5keSNL8JhgyvwSazpz4cLNJ/MrtZEKrdi9V+p
         7aAmF64KnDaz55HrkMDrH6jzwkm7mGnId+ZVzx14wl8gNTwknxcK+TgHyZ/+A3o4snYE
         Ib/JRbws81EAGFhLDfOMy4VK97WHKzYBXThzd/0Wwd9m/UFMW5RJfAne6d+WHxh5wPfw
         sCoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612267; x=1798217067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IsLjF/bn8nTyudH6wWozdqyyk9GrR0MPLQL3Wzc4gog=;
        b=k80/JhCYe4csyVTTln+LIXj810yzWweHXK/Q89l0RApRS1FSDvlxBFs9wRAbL1Ba7J
         YfcpgUQh25Q4/zJ2VApfPZ592VvA7NH/OFM+obYHEcFwvYhECFoPuts2CaUB9N7Cqz3c
         q5TkjY5REf/8nzf9yBRqLf4V1aQQvfuUTyLXZG01q1ciwtDyAlhwUx4bpdaLKjvAo22t
         vS2JOkBmEwP08hFeX+rH3SuR/9DMaVUuJSsIVh7lm38kdf0RfWmbDHhBgD3QGeZwvHcC
         Tvvzt4k0PRZjPSlYup4wIqDs9SQzCcYULVI8V/hDG+oJs2mbg7ddnxWnQy/3VF67kytI
         ESZw==
X-Gm-Message-State: AB4q+uGMyXbN7Wj2zLPvSCv0rgiyAWV3ccwXm6UHdw2IqIdB+ytFotqz
	z4BQi4AiYLXO2lCzgoIwjm35Ww1tRja18AencS1LfXkr9mJGVZjm5bsszO13888E6BA=
X-Gm-Gg: AZFdTZdVYKA8bRkU3aeLOnlHChJRk5yTb4bH9h1yctoTtEHoKb3JFMQ55HSTEfvY2kz
	AJDBxonw07gcjLlKDVLl1EXaK5ngDVf0+qHzS8ueth18iH67ZnmUtLCwA6+aRo5vEBQexpFN7n1
	k6g4OgY9PWMZx9lj/4uYaZT3INqShfIpSS9DqRqHq0hQH7mPFM5OO5omy5bA/87r//G4Qh9mcBa
	VT5XPTj+r9A8lo1GjUHAFVDrA6s6DVytsQzqk7zgJtj7e5IXENgpCKpujD1M9QFjYeQGgCm1G8n
	nOauRzG0Hwyp3mcKB61v7C5Tyv0uJ8Ky84rI39VpoizOyHj5LObJSHWDU6yfvwnCUn70NUwpeKO
	mA+nGIikpxaTt1d+FfHnpMcO0lnZ1IZQwbTsEOWAUiZa/k6RNWTcxHwG8AM/jaK6um4d4QQDfW6
	YOdrJ49qGQe7EUHQ6mcc7QkKrtKebye04nsq/2q/eTsvFTpw8LiufOjCxvnUwxU/0KZnes12DD5
	y3k2674OoZGbxyz3oPmEtgnl9hq749/va4ZELC43p/DwJVUNxgyOYYAaZM821Af85/prSkNV2wL
	H65RVLXD0EnYDiMiadtZ5g+MNKj71wHzmik+OW6DF4v15jybXvNMQwrNkuxLn/sAAo+Ni1RpsBh
	WR8iCtBx1pwc6NoOif5L+u/tGMQ80PGOjpkGLdD9pFg7mVNWNW71QvyULIbO53yWuminA/En/Cf
	4g
X-Received: by 2002:a05:6102:5605:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dd6c358cb7mr2962328137.27.1797612267455;
        Fri, 18 Dec 2026 08:44:27 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd7b1be82csm950769137.1.2026.12.18.08.44.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:44:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 1/4] doc/functional-bap: Document switching from CIS to BIS
Date: Fri, 18 Dec 2026 11:44:13 -0500
Message-ID: <20261218164416.2030520-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218164416.2030520-1-luiz.dentz@gmail.com>
References: <20261218164416.2030520-1-luiz.dentz@gmail.com>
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

Describe how to retain the bonds while switching a headband and
earbuds or two earbud pairs to a broadcast from the same source.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-bap.rst | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index da2172a64ab0..bd864321bb89 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -829,6 +829,43 @@ Concurrent broadcast receivers
 	and can be reacquired after restart. Powering down the first set
 	removes its transports while the second set stays active.
 
+Switch from unicast to broadcast
+--------------------------------
+
+``test_bap_share_headband_earbuds`` uses one earbud pair and one
+headband. ``test_bap_share_two_earbud_pairs`` uses two distinct pairs.
+All hosts use the same controllers and retain their bonds throughout.
+
+:Setup: Use ``client/scripts/bap-share-source.bt`` on host0. For each
+	earbud pair use the left and right scripts and ranks from
+	`COORDINATED SET`_. Give both members of the second pair the SIRK
+	``F89C121D8F1B3A946F71E42AC5742086``. For the headband use
+	``bap-share-headband.bt``.
+
+:Steps:
+	1. Pair the first set as in `COORDINATED SET`_. Then start and
+	   pair the second set, or run ``advertise on`` on the headband
+	   and pair it with host0.
+	2. On host0 check each transport with ``transport.show``. Pass all
+	   paths together to ``transport.acquire``, then to
+	   ``transport.release`` once active.
+	3. On host0 run ``disconnect <address>`` for each peer. Leave the
+	   clients running. Use new `bluetoothctl` instances for broadcast.
+	4. On host0 run ``bap-share-broadcast.bt``. Pass both paths from
+	   ``SetConfiguration`` to ``transport.acquire``. Their numbers
+	   depend on the previous unicast sessions.
+	5. On the peers start the broadcast sinks and select their BIS as
+	   in `Concurrent broadcast receivers`_. On host0 check each peer
+	   with ``info <address>``.
+
+:Expected: Unicast uses a distinct CIS per device at 48_4_2. Each earbud
+	receives its own channel (120 octets) and the headband receives both
+	(240 octets). The interval is 10000 us, maximum latency 100 ms and
+	retransmission count 13. All streams become active and return to idle.
+	After disconnection the bonded peers discover the broadcast from the
+	same source and acquire the same channels on BIS 1 and 2. All peers
+	still report ``Bonded: yes``.
+
 TRUE WIRELESS BROADCAST
 =======================
 
-- 
2.56.1

