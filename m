Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937134;
	b=3iO6ZUqAz8IEnpI/146EE2q1B4n76fJEvT6GlD1JNCcvv+jmQpshVKKRtoFX+Lkg0pqZ
	 XBtqkAQ8dh4X3zbT8Eiic5CV+Fp2XgJPPkYYFOfr0yN/p8GEWQhB3Hun7oOqhpeDf+Qgz
	 hPHGp+6ScSdGWxRhfD2u3FNTyfNqvTeDO9yULAXpinBJwIoATZcBwqb8blAJn6PO3Ca9m
	 OKraRvHlSg0bSNj5fH1Q+TgASBTAVRfSkWe48eEy2q58rE4ehwzB20lW3AgYxTCJbMpzi
	 suNxa2Eb0aRz0bsVDy22BUm6SrI41tsgZldtnybUt3nhZ1olp0yN4kwZU1+T395dS8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
	b=LjJ/hNOmUHXisiUtGO6QCOxGHquizKb9VlqIqiuGR4hzedpIKDaHiEtT49ArvVbhtGs2
	 +kEuwRC07enTb1eLCwRwXozlIgONrgiLQnlVVHtKyhp3JRh6FJmXxJqL+T3SIwbqBUXZo
	 K7fSxsrkrBy4H+zp5dp+88a3QAmu+hVdLoF6GxW+1qVoko67VOOLH7mQ9sz2j0l967ilb
	 DNlz9QWxLJlopeTWdS7apAKIcLRtBVY1XzZ/D0gg1gBcnwU3liNPvfn+wesHgF6uSCGwB
	 zbm7/6co/7A7l2BUs6RRhdap5CwIZaLdMkHr5ycPZsnUFG+QgQZI66sucJpOQguGc3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNKtocK5;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F694606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F694606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNKtocK5
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f04aa0b54fso126927e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937133; x=1797541933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
        b=dNKtocK5zNWF0EZUv3QsJGaUofSuKd1nVSkV9WzYJKIcUjZX4IV9oNRrMYaqh22NK0
         /7EeeBvOOuq0jQb81fgSnVVzMPbafa20hv5TwE6Q5uTymxh0QJ0vzkIaxVH39Hwy0mWC
         lDuWZc/i5PbGbeUF/BbT6sVXHw5/D8/e0gehg//DSfhMJaO3nIlwS/Oo5hgXiQ96tgn+
         EVAaJYM9tAwljKq832fBIoc+lj8eht2CzBIUqsNEJ7hlGVxTiL8B7jQZvVMG2JwwmMyJ
         IPRVtpcHCfzGcvsprwCIrIlYT4twNIGwXcKHu373u8VB44Bziw29AYe/KMGhbGCbLp7C
         0neA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937133; x=1797541933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uLtWGrJbzkgqrh4gYGjA0fjo5h5UDoYSUnGTNlL7CrQ=;
        b=ljxvb+6ucBVLWrGVDRyyt+yy+UMGWsim6q0LzfS0TN65ovWrSRlkksq13VasB1qAvJ
         4yphscmzNTWzxwkP/7NzF9mwkqTE5wzvAusIn9desCgpnLSFCnjUkdvDsmCZILnfi73j
         W1XVdIQSz7y18FAXYdhXJ1D3VzGnT/jO8Di+qYQaUzhhRsdzMRhrE48OLGTx6oc9ikxJ
         w3zuU9H5rkJ4SPmRgcEg1p07UXnY+8hBvsLAH8cwCaZy0qWIGkNEzg4gZHPU2C/nhwH/
         Cremy6NLrWdpV+6WAdHa6T3Dei4zVOGaVlQhqHYWpSKZAB8xoRjawlcyrUv07EzaDn5W
         +/wQ==
X-Gm-Message-State: AB4q+uEj/q3KWEcWZnxkT8fb7wLurY4pbuGqp5yCfeZRhRMd838PJ1Om
	eJcYtFKM9FVAWu3J8isyKc7pkRlOL4TUorqVoGbNLSS2X8BaAOSMbQ1MYwvBJyhf
X-Gm-Gg: AZFdTZdJlUDuHtgn1vZkQiGJYRRlVNCHnIGXuWAAPbS1lAm3ZTGXh1XQrY4UY8Ith3+
	hfFX/v6ipJAhBVMn0NFCapH80fO1Hv6Vqg2f4EuDJEnQxhXPQcucqoCLWDXnk8gTuDFp+T2OO0S
	eDsqc1RXLJk7Ly9jsQ0cOUY+ELyygh/o5BYaVsFW1KtScvea6/XmtzOXzTJt4SyzAPJX8ct93Nt
	YRMro52DF+VP+1qzJ8BMQif4q7QAHyDVfdNKGhHG5625LVfq4+HnPVkmnyv7DT/pZU/cqzQ1a4y
	q8VhWlpt+Im9wMYKN+JhyjixDGPE8TQh83zTEIDiZC/5gsmOfAYr19qVvRkHrIqz2q0HCsZVbqm
	Pz3J1v7bmwr2DJK2Wzek2y9YpxupR3bd0qCLZa9+/TwoUOEV2xz005AuRbS94G59O7yEcfmqP0F
	0JQukWR72Hg6Ar8L3UgEe2S9TFVhuGEUg43h5dHf5TQrKujLQBYUHeOSguBjBoCPrN2w8mRt/14
	9MIpFM/4xwaDFjP1ds3wOnP4ELxHSjdSOCn4YGQRiNmz57MZbs0g+gkdU3cwFxcPKiZN9okdG18
	nNZKcOsO/pj5RdI6muJSKVF8aa6kti+nBaVIpJMJsu/EjA6XP0jWGz7RlGNEFsPYsOADsgZYVU6
	/Fg15yJwCsU8RQu8oVc0iDaoa2R6AW+qE6VKKa9umoeh/3fuaRR+wVPef
X-Received: by 2002:a05:6122:3906:b0:5e8:c908:d60a with SMTP id 71dfb90a1353d-5f06760b761mr618908e0c.9.1796937133047;
        Thu, 10 Dec 2026 13:12:13 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.12
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases
Date: Thu, 10 Dec 2026 16:11:26 -0500
Message-ID: <20261210211148.3821870-19-luiz.dentz@gmail.com>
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

Describe the SMONO streams of audio configurations 8(i) and 8(ii) at
16 and 32 kHz, and broadcasts of audio configurations 13 and 14 with
the 48_4_2 preset.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 185 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 171 insertions(+), 14 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index ca00b41ea290..7d3bef9532a1 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -475,25 +475,35 @@ Two hosts, with no connection between them:
 ``client/scripts/broadcast-source.bt`` on host0
 	Registers a Broadcast Source endpoint
 	(``00001852-0000-1000-8000-00805f9b34fb``) with LC3, configures it
-	with the 16_2_1 preset and acquires the transport, which starts
-	the broadcast. The stream is encrypted with the broadcast code
-	`bluetoothctl` uses by default.
+	with the 16_2_1 preset on a single BIS carrying Front Left and
+	Front Right, i.e. audio configuration 14, and acquires the
+	transport, which starts the broadcast. The stream is encrypted
+	with the broadcast code `bluetoothctl` uses by default.
 
 ``client/scripts/broadcast-source-pbp.bt`` on host0
 	As above, but adds the Public Broadcast Announcement service
 	(``0x1856``) to the extended advertising first, so the broadcast
 	is a Public Broadcast Profile one.
 
+``client/scripts/broadcast-source-ac14.bt`` on host0
+	As ``broadcast-source.bt``, with the 48_4_2 preset.
+
+``client/scripts/broadcast-source-ac13.bt`` on host0
+	Configures the 48_4_2 preset on two BIS of the same BIG, Front
+	Left on the first and Front Right on the second, i.e. audio
+	configuration 13, and acquires both transports.
+
 ``client/scripts/broadcast-sink.bt`` on host1
 	Registers a Broadcast Sink endpoint
-	(``00001851-0000-1000-8000-00805f9b34fb``) with LC3 and scans.
+	(``00001851-0000-1000-8000-00805f9b34fb``) with LC3 for Front Left
+	and Front Right, and scans.
 
-Both test cases run for each source, i.e. with the ``lc3`` parameter
-for a plain broadcast and with ``pbp`` for a Public Broadcast Profile
-one.
+The first two test cases run for each AC 14 source, i.e. with the
+``lc3`` parameter for a plain broadcast, with ``pbp`` for a Public
+Broadcast Profile one, and with ``ac14-48_4_2`` for the 48_4_2 preset.
 
-test_bap_broadcast_transport_created[lc3|pbp]
----------------------------------------------
+test_bap_broadcast_transport_created[lc3|pbp|ac14-48_4_2]
+---------------------------------------------------------
 
 :Setup: As above.
 
@@ -515,8 +525,8 @@ test_bap_broadcast_transport_created[lc3|pbp]
 :Notes: The sink does not need a Broadcast Assistant here: it scans,
 	finds the Broadcast Source and syncs by itself.
 
-test_bap_broadcast_transport_acquire[lc3|pbp]
----------------------------------------------
+test_bap_broadcast_transport_acquire[lc3|pbp|ac14-48_4_2]
+---------------------------------------------------------
 
 :Setup: As above, with the transport already created.
 
@@ -537,6 +547,47 @@ test_bap_broadcast_transport_acquire[lc3|pbp]
 	match the one the source encrypted the BIG with, otherwise the
 	sink cannot decrypt the stream.
 
+test_bap_broadcast_ac13_transport_acquire
+-----------------------------------------
+
+:Setup: As above, with ``client/scripts/broadcast-source-ac13.bt`` on
+	host0, e.g. a headband taking both channels of the broadcast.
+
+:Steps:
+	1. Source: ``transport.show <transport>`` for each BIS.
+	2. Sink: wait for a transport for each BIS, then
+	   ``transport.show <transport>`` for each of them.
+	3. Sink: ``transport.select <left> <right>``, then answer
+	   ``Enter bcode[value/no]:`` with the broadcast code.
+	4. Sink: ``transport.show <transport>`` for each of them.
+
+:Expected:
+	1. The QoS of the 48_4_2 broadcast preset: ``QoS.Interval`` 10000,
+	   ``QoS.SDU`` 120, ``QoS.Framing`` 0, ``QoS.PHY`` 0x02 (LE 2M),
+	   ``QoS.Latency`` 65, ``QoS.Retransmissions`` 4,
+	   ``QoS.PresentationDelay`` 40000 and ``QoS.Encryption`` 1.
+	2. A transport under ``bis1`` and one under ``bis2``, with
+	   ``Configuration.Location`` Front Left and Front Right, 48 kHz and
+	   a frame length of 120, and the same ``QoS.Interval``,
+	   ``QoS.SDU``, ``QoS.Framing``, ``QoS.PHY``,
+	   ``QoS.PresentationDelay`` and ``QoS.Encryption`` as the source.
+	3. ``Acquire successful: fd <fd> MTU 120:0`` for each transport,
+	   as the sink only receives SDUs of the size the source sends, and
+	   both move to ``State: active``.
+	4. The QoS is unchanged.
+
+:Notes: The maximum transport latency and the number of retransmissions
+	the source asked for are not advertised, so the sink cannot report
+	them and they are not checked on its side.
+
+	Fails with kernels which report the QoS the sink was set up with,
+	rather than the one of the BIGInfo and of the BIS once synchronized
+	to the BIG, or with a `bluetoothd` setting the QoS of the BIG sync
+	as transmit QoS.
+
+	Unlike the true wireless pair below, where each sink syncs to the
+	BIS of its own channel, a single sink syncs to both BIS of the BIG.
+
 TRUE WIRELESS BROADCAST
 =======================
 
@@ -685,9 +736,10 @@ colocated on host0, sharing its own broadcast with the Scan Delegator:
 ``client/scripts/broadcast-source.bt`` on host0
 	Registers a Broadcast Source endpoint
 	(``00001852-0000-1000-8000-00805f9b34fb``) with LC3, configures it
-	with the 16_2_1 preset and acquires the transport, which starts
-	the broadcast. The stream is encrypted with the broadcast code
-	`bluetoothctl` uses by default.
+	with the 16_2_1 preset on a single BIS carrying Front Left and
+	Front Right, i.e. audio configuration 14, and acquires the
+	transport, which starts the broadcast. The stream is encrypted
+	with the broadcast code `bluetoothctl` uses by default.
 
 ``client/scripts/broadcast-delegator.bt`` on host1
 	Registers a Broadcast Sink endpoint
@@ -883,6 +935,111 @@ test_bap_unicast_set_disconnect
 	without the rest of the set being affected, as when one earbud is
 	put back in its case.
 
+SMONO
+=====
+
+Stereo music from the initiator and mono voice from the acceptor at the
+same time, e.g. a call with music playing, over audio configuration
+8(i), a single acceptor, or 8(ii), the two members of a coordinated set:
+
+.. code-block::
+
+	AC 8(i):
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1                  |
+	| initiator              | --------------> | acceptor               |
+	| bap-smono-initiator.bt |  CIS 0, F.Left  | bap-smono-8i.bt        |
+	| PAC Source, F.L + F.R  | ==============> | PAC Sink, F.L + F.R    |
+	| PAC Sink, F.Left       | <============== | PAC Source, F.Left     |
+	|                        |  CIS 1, F.Right |                        |
+	|                        | ==============> |                        |
+	+------------------------+                 +------------------------+
+
+	AC 8(ii):
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1, left member     |
+	| initiator              | --------------> | bap-smono-8ii-left.bt  |
+	| bap-smono-initiator.bt |  CIS 0, F.Left  | PAC Sink, F.Left       |
+	|                        | ==============> | PAC Source, F.Left     |
+	|                        | <============== |                        |
+	|                        |                 +------------------------+
+	|                        |      LE ACL     +------------------------+
+	|                        | --------------> | host2, right member    |
+	|                        |  CIS 1, F.Right | bap-smono-8ii-right.bt |
+	|                        | ==============> | PAC Sink, F.Right      |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> audio flows towards
+
+``client/scripts/bap-smono-initiator.bt`` on host0
+	Registers a PAC Source endpoint for Front Left and Front Right
+	(``/local/endpoint/ep0``) and a PAC Sink endpoint for Front Left
+	(``/local/endpoint/ep1``), both with LC3.
+
+``client/scripts/bap-smono-8i.bt`` on host1
+	Registers a PAC Sink endpoint for Front Left and Front Right and a
+	PAC Source endpoint for Front Left, then advertises.
+
+``client/scripts/bap-smono-8ii-left.bt`` and ``bap-smono-8ii-right.bt``
+	Register a PAC Sink and a PAC Source endpoint for Front Left, or a
+	PAC Sink endpoint for Front Right, then advertise with the RSI of
+	the set, the members running `bluetoothd` as in `COORDINATED SET`_.
+
+Before pairing, the initiator selects the QoS preset of both its
+endpoints, which `bluetoothd` uses to configure the streams once the
+services are resolved:
+
+.. code-block::
+
+	[bluetoothctl]> endpoint.presets /local/endpoint/ep0 16_2_1
+	[bluetoothctl]> endpoint.presets /local/endpoint/ep1 16_2_1
+
+Each test case runs with the ``16khz`` parameter, using the 16_2_1
+preset, and with ``32khz``, using 32_2_1.
+
+test_bap_unicast_smono_8i[16khz|32khz]
+--------------------------------------
+
+:Setup: AC 8(i), as above.
+
+:Steps:
+	1. Initiator: select the preset of both endpoints.
+	2. Pair over LE: ``scan on``, then ``pair <acceptor bdaddr>``.
+	3. Acceptor: ``transport.show <transport>`` for each transport.
+	4. Initiator: ``transport.acquire`` for all its transports.
+
+:Expected:
+	1. Three transports are created on each host: two of the PAC Sink
+	   of the acceptor and one of its PAC Source.
+	2. On the acceptor, the PAC Sink transports are for Front Left and
+	   Front Right on different CIS, and the PAC Source one for Front
+	   Left on the CIS of the Front Left PAC Sink transport.
+	   ``QoS.SDU`` is 40 with 16_2_1, and 80 with 32_2_1.
+	3. ``Acquire successful: fd <fd> MTU <read>:<write>`` for each CIS,
+	   and all the transports move to ``State: active``.
+
+:Notes: The transports sharing a CIS are linked, so acquiring one of
+	them acquires the other: `bluetoothctl` reports ``acquire already
+	in progress`` for it, and a single acquisition is reported for
+	that CIS.
+
+test_bap_unicast_smono_8ii[16khz|32khz]
+---------------------------------------
+
+:Setup: AC 8(ii), as above.
+
+:Steps:
+	1. Initiator: select the preset of both endpoints.
+	2. Pair the set as in `COORDINATED SET`_.
+	3. Each member: ``transport.show <transport>`` for each transport.
+	4. Initiator: ``transport.acquire`` for all its transports.
+
+:Expected: As for test_bap_unicast_smono_8i, except the left member has
+	the Front Left PAC Sink and PAC Source transports, on the same CIS,
+	and the right member the Front Right PAC Sink transport.
+
 TRUE WIRELESS BROADCAST ASSISTANT
 =================================
 
-- 
2.56.1

