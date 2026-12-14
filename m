Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269604;
	b=fVGxGM+HacE+C7UdcNu2uK45PLcnQuB5xr05UgJ0O0Zsb/DKGjj4/+ubqUjoLhfdddYl
	 l1K8eJDFgKMtE4R1FWsOhnR0lZYmgyPfjciME1uNOxAG+F1h1BsRnK5f0CkV7ZnJ1GFae
	 ZSKkg+ai/UcVmwaJC3wqzSz1yzN24HlavDo5cFvIYHPn+7IJfaLdF0ac6Be1aEDAzyLek
	 7nSVpfXIJtWFc00zVQ/D2pjw30cJGnZEedKVRwJI0bDSUC0JUMphXl/srFAS1Ic5hsS45
	 1ElP1As6PtI4rtoWgRixbi9GD0cdHHtZ23O1ub3jz69StUasJ0kI7g3RiQA9LjerDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GVHM8OoHBo0iUYpS/LJTYhdMKNJQ8yTnxmKaHmcbsN4=;
	b=SGGi3A8w2aLikHkSPvqsOg2KKgKZ4mHJPlbE+g2im99JDr03Op5I6Wwcxd71qteyBW8l
	 4QzZ8ngPywSj7P/BaxIfRR36T7nVhXB9WNVnhbVi9lwr1gnylEbwedkwgjzz0z3j4meqb
	 k0vsxyEiEfCh/LcD488Skb96pDLHkD6LikVo5SpH69LtsHSQVMpnlD5RQPUfJ4F59DdK/
	 4FG265tpT6jGzvsVWAWkakcyTN8NTiIwy7hYWAOQe70HBCMYjwQnQhqpF+l6KZKRTvSOH
	 JdL8pkeKfIoFuQeXiVQnsIS6uP/glZcuw6kjB5NyN70vYTVkY2XO+iArO2hAsStRzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zaVtM/v+";
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2BF606A686
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2BF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zaVtM/v+
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db135ccd09so1860731137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269600; x=1797874400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GVHM8OoHBo0iUYpS/LJTYhdMKNJQ8yTnxmKaHmcbsN4=;
        b=zaVtM/v+4Ef3D+9I5ifMqO3VaKtd6vKSYdO0R3rAkdR9NCYGdDyO6RHqSw49VpgYVU
         a4skfxKn/SR43PTY8q+WKfazb1hYm2kJcCEQl7rAmh8tm7Ur7H0BetX6Z6MXYPdnrKFL
         naeyWH2Ng/ZkVWGzMMzj7BGja9Ly0u5c3ijbT/lCbt10wzkrOiYG4lS5oYE+yTN2Itft
         xFZ7ohEn/COhq8zVBTrlSnQrZVnK2JxeNYbsu7rcl6FWLIo3tJ182Y3SqBXTGflRB3Gg
         0wqp5XDhGPqD4+zfU8i3ywVIOlrNfZAx9jMv7kV71D/fwau0pXXsKb382THjxmvtnfST
         ki6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269600; x=1797874400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GVHM8OoHBo0iUYpS/LJTYhdMKNJQ8yTnxmKaHmcbsN4=;
        b=J2EBtkxOk8OH8lhTGAwzWO135uDysP+2pa6ZuQ0NLk05kDyvLfby1rDqCx84ekQvzv
         CSbZEX0mXq6hla3eQCEuARZFZjM+6nXh8pdpQCpuRpSMazlc8qmYfzqkWnG5Yku62Cc5
         Gxykc+1WHmk/01gLuLaIvPv5V5qnvXn+R3M60sOCkyjI+WxT5MovxUTdoqqEsWtcrXm6
         iUbEhy723NkoIoXyE7mFRaWHVozLZjgtFWCta+dZZALVGwBmNkVDkPfEeFWQxzfPIo95
         ykXtNYeNguUuMmsLxaP5sfKE72vXJtDrIq7fsvRHbwQLz/jIQyfAl3fgmw9K0hN74qB+
         RdSw==
X-Gm-Message-State: AB4q+uHsRC7k8xhqO6mmfVlNl+AVtuj2XLr7LlN3ahK3qIE3z+X1jgj4
	mOiv3KF+21+xODFUCWy2vcR28a/5kjl8K4rNx1C74SxYohsCZtO7T07yvqVJnzXa
X-Gm-Gg: AZFdTZcPBWXTpa6CAUxzZYBbw8C9NIs+ycoGTyC6yVl/HzuKU2yqHd8mr39d+QRk9o7
	ssKqateUKRiONCGo6+Jbux2WSs/PzgZA1jK6iify4pQZutT/oDsRcouW2OzrhNZeD2Jq/xydmid
	VzwVS4sxlRENT3wOzsy6fkzjOoTE4mSriO21lfZWuE/uT/aOLi40JdCKJs/umvZYSpFKtIKdz7c
	TKVMnMYmZ8YJqh3ywQtjJmL6Dr3bqm4vXhwq28fK+GCtO8yXORHuGwY/XpL3ByRpz4Io2/NgAQf
	IhNZ0/iB7OwslsW3xTmcap4oB9oANTYCmcaZ1cqMU0W3ChPolYsiEl4FiR/PKGoGsw4KV2Qyd7k
	KG/XbkKMQaai523anB8cBNuXPFBdzUmIwAvt2yLHtX9kD2lXl+50BqQyVsSJKfF+6cpHxHPpWpj
	zVV2BiMVxPiDp7bwFqjK0nDDppmzyl+YFqIQZjpRUOxTSUoC+wlM3/yrQql7wVB2Ur6i3+PHdEQ
	2llggZgeHnwBzWERl+OVPRI9dpmRJ61maFBvy5MUTQe1SD+yL13M4VSF44KxpDQFAuIQMKRJNU5
	YDOLTHZoLNAZS03+PPyrwyIGDt4c2ioTda5OwwKdXjbzexFWxpufzJAXP5bBCcr3Reue9V/kVAf
	wLsdoW9bjNskQAGfX/wh6bmURcthtVfxyF8kcHwMyBYfSf8P8CpWZXl4=
X-Received: by 2002:a05:6102:8688:20b0:7db:b79a:47e6 with SMTP id ada2fe7eead31-7dbb79a91b0mr483636137.11.1797269599841;
        Mon, 14 Dec 2026 09:33:19 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 18/39] doc/functional-bap: Document SMONO and broadcast AC 13/14 test cases
Date: Mon, 14 Dec 2026 12:32:33 -0500
Message-ID: <20261214173255.1070867-19-luiz.dentz@gmail.com>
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

Describe the SMONO streams of audio configurations 8(i) and 8(ii) at
16 and 32 kHz, and broadcasts of audio configurations 13 and 14 with
the 48_4_2 preset.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 186 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 172 insertions(+), 14 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index ca00b41ea290..3ad6d00c9cae 100644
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
 
@@ -537,6 +547,48 @@ test_bap_broadcast_transport_acquire[lc3|pbp]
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
+	   ``QoS.PresentationDelay`` and ``QoS.Encryption`` as the source,
+	   and no ``QoS.Latency`` or ``QoS.Retransmissions``.
+	3. ``Acquire successful: fd <fd> MTU 120:0`` for each transport,
+	   as the sink only receives SDUs of the size the source sends, and
+	   both move to ``State: active``.
+	4. The QoS is unchanged.
+
+:Notes: The maximum transport latency and the number of retransmissions
+	the source asked for are not advertised, so the sink does not
+	report them.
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
 
@@ -685,9 +737,10 @@ colocated on host0, sharing its own broadcast with the Scan Delegator:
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
@@ -883,6 +936,111 @@ test_bap_unicast_set_disconnect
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

