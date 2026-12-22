Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.85.10.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932229;
	b=MNHWM7cgz01Ceehvh0XDfEQ1dICyC7hRV2/RSwoH38EPLH25x+VXCgLUKeYCPcfF0FMf
	 hTV/XBI3WPdnosgHWhPOd4cRSybmgM5f9uaPsQQ7N5B/ebERdvG7dkSvH8MExFbnh4iSp
	 JmiuQd2Dj9PyG4pAZ2YWGe4fyoOa5yCAvBHg3UE+ZPKXJEPLzIg7Z238ohfJGWsRizxVm
	 YhlnM9MsVzjISKxeNBRQhuoLEp70eKzm1BHlBizBxWujThxgwvIBsHx/gJk4h9v6h4qiT
	 F7htMq3OBHKNj3oUs//IXsfP+07OAvxSQFHhiOlxn2JXe72uCgNpeEvOogQSqUVve/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932229;
	h=DMARC-Filter:MIME-Version:Subject:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Bar:X-Rspamd-Report:X-Rspamd-Score:
	 X-Rspamd-Action:To:Received:Message-ID:Date:From:DKIM-Signature;
	bh=8mGzpgRHUglP6+GTRiIg0z7Sc85PVPmGjoatrFTzMEs=;
	b=Kcz3AUCeosbIP8BTJjMmYSGSRR7nc3WJMdU1FafruJ0GHp5507g2pVzJq3UkE03hbMrm
	 ++/KYErbKTEn4WEtk9lm87ZvtEVaKuw//2ZCT26EHG4gUQ34mSiBkY/z1UPLmcSdTw5WP
	 WyMEIDzynmYoPR3yi2kJuKPa44M7/7u50qht9MGeJ3pzX4Jr319XPP4R8GYGTQDUZpUnS
	 6OoWvACYjVipqnPCrlsFUb9YkJ1st6XWMds+mSoYIfuiWC8Kb82gki/Ia4WEp1hTh58GM
	 TIgejjxzpFhEPNK8lG2HeJwt1ChZCoIzqoJzNeo3ptloRcgPvHPTdPfRstZJ498yi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duck.com;
	spf=pass smtp.mailfrom=duck.com;
	dkim=pass header.d=duck.com header.i=@duck.com header.a=rsa-sha256 header.s=postal-KpyQVw header.b=t483e08y;
	arc=none smtp.remote-ip=50.85.10.2
Received: from smtp-outbound26.duck.com (smtp-outbound26.duck.com [50.85.10.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04599606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 09:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04599606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=duck.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duck.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duck.com header.i=@duck.com header.a=rsa-sha256 header.s=postal-KpyQVw header.b=t483e08y
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: [REGRESSION] Bluetooth: LE link dropped after 2 s if remote features
 take longer
Content-Language: en-US
Content-Type: text/plain;
	charset=UTF-8;
	format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Bar: /
X-Rspamd-Report: FROM_DN_EQ_ADDR(1) R_DKIM_ALLOW(-0.1) MIME_GOOD(-0.1) DMARC_POLICY_ALLOW(-0.5) R_SPF_ALLOW(-0.2) R_DKIM_ALIGNED(-0.1)
X-Rspamd-Score: 0
X-Rspamd-Action: no action
To: linux-bluetooth@vger.kernel.org
Received: by smtp-inbound1.duck.com; Tue, 22 Dec 2026 04:37:01 -0500
Message-ID: <C3390118-87EF-411C-9D13-C56A46A07815.1@smtp-inbound1.duck.com>
Date: Tue, 22 Dec 2026 04:37:01 -0500
From: jabla3000@duck.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duck.com; h=From:
 Date: Message-ID: To: Content-Transfer-Encoding: Content-Type:
 Content-Language: Subject: MIME-Version; q=dns/txt; s=postal-KpyQVw;
 t=1797932221; bh=8mGzpgRHUglP6+GTRiIg0z7Sc85PVPmGjoatrFTzMEs=;
 b=t483e08yy8OvQPidb2Sf0WFsFxXPyEd6zvgxh2m9EmlaMyVpyAWw+c+bXqFfovCtoBKvbUikJ
 Oi8lhQu/A65UW6pl8u14CQw+BUStHXzfZKRKyI0gdIaE4lDc1WgOHYuLOPzkm9UOa8YMPPFo6lH
 i5HvxHmVx2ryFsi3WmIDW4g=

Hi,

since v6.19 the host drops an auto-connected LE link after 2 seconds if
LE Read Remote Features Complete has not arrived by then. My mouse ends
up in a loop of connect and disconnect whenever a second LE link is up.

This comes from a106e50be74b ("Bluetooth: HCI: Add support for LL
Extended Feature Set"). hci_le_read_remote_features_sync() waits
HCI_CMD_TIMEOUT for the event. On timeout le_read_features_complete()
drops the last reference while the connection is still in BT_CONFIG.
Up to v6.18 the event handler dropped it without any host timeout.

A peer with a high peripheral latency can need longer than that. Time
until the event with my mouse (Lenovo WL310, interval 7.5 ms, latency
48) on a Realtek RTL8852CE:

   only LE link:         about 1.1 s
   second LE link up:    about 2.2 s (measured with the timeout removed)

A Logitech MX Master 3 on an Intel AC 9260 gets cut the same way:
https://github.com/bluez/bluez/issues/3068

That one does not reconnect at all afterwards. After the timeout
HCI_CMD_PENDING stays set and hdev->req_skb still holds the features
command. The late features event then completes the wait of the
Disconnect. hci_abort_conn_sync() deletes the connection before
Disconnect Complete arrives. There is no Device Disconnected event and
the device does not return to pend_le_conns. I took this part from the
code and the timings in that issue. I have not reproduced it.

A patch from Andrei A. Bykov replaces the old hdev->req_skb in this
case. Only another part of it was applied (a2de9855e7e0):
https://lore.kernel.org/r/20261125130828.18441-2-andreiab9019@gmail.com
