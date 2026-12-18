Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579324;
	b=xYsnX+BGO2YLaw2bowO74Bo826KmaIJQntyGcBiFoTuxzU0VWRRsslnTIP3epF80heNN
	 +94uHMlrC1+qWlJJuj7ckmftQZgxUAfYqqf4PK9PMYqU/WNrpaXauM+njZYYJAOw3sBL1
	 WA9nSimf6DN4SzipIUcs5vWZSTCMVMQqIDgPwhw2rJ29QL5lGx7aGYy0qOIXA6MZ+OPE/
	 dfYK3yRL3J/6zwn2rkkMHEGp9WEA3PDkYOygZ6JqNQie5rT0Ko2DGALLJh8+vdYowvwMB
	 itaCRj/JHEiQY/F8O/Oxb2DQzVyJGcbHPbA8U/seoGqC7WGnd7E9VbyCN6ECVm7G91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zKug3SzNIe1rV77cwA7xQonJdbS4Xvv4qZ0TUToFfro=;
	b=g0vmVjw/nxTrCpBwe9ZpEpOKPGeswo4xXhKm4e7s+AjlJFXBYDqlBLhrpPRhR6si6EaN
	 q0h0T8CAPJ9/Cvx1R8FKMVct9mwzJadv8nzrFepvp0K0phFDqz0nV5zA3Q3z1s4CuU/wi
	 F5XqLmuXywr7EQtDmlPSuwwKzDrbLjIjx7n92gZ0UNEZCAcLJ4ENes1hJH2Dp7VF7IA61
	 SBKPeCi/BKhrCsOPpX5bN0BdsMUuNGlikthAQqSGx7UKUfqpd8q3mpD8Ljz59orr2tMqY
	 opuwNWEcqHXBtkn5X/Ss1VgGK90La5BqRdgBd88hR6q9Pf0iWCIyJ4Lm4sqTLBBzq+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=e7VKajoY;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4771A606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4771A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=e7VKajoY
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c54aa00e9bso1349311e87.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579321; x=1798184121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zKug3SzNIe1rV77cwA7xQonJdbS4Xvv4qZ0TUToFfro=;
        b=e7VKajoYi/3h6zKp/A7QfcDSxG4S5wXEtllvq6EhGHfRbJM5brBTM6W3zHFxtE7TzR
         SltbBSaYyOEj4JKjjVOfeNr9YOuxPLnXPAVF7R4q5fy/j80KVILp1z6YQFpCR3Nsfjpy
         I7UODHGj4i8dGCjpxF09O50mUllw3/eOS+7Gk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579321; x=1798184121;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKug3SzNIe1rV77cwA7xQonJdbS4Xvv4qZ0TUToFfro=;
        b=qMlw7SaKkv9cvkN+OV0bS6tv4h8QNQNAtdbfDdEZ9gUhIs/r20nWvO0RW5YhgDZlsr
         axNkjSJPe010VHHbn1GecnJfiBy7FTTjoaZdbjoywr87g+x5LvKBc+DUaf4CqyBCYpZU
         L6FA4MIInbWc2IyeJldUXFm77phOZeQkzTYdciNiqHdmEXLo2Y43C7M0IQFh49hgpczr
         CFWA/9fHleiTbmUsJfSBVT9DAcb+uGI+QlmjJT8RXRw2vYgjXNVqn1KCmdI23wczrz7P
         xtseIl4G9cHKTWzdd3kj9f4TxZJbFyvdY/DzKolrllSev2OeCGcJ8ypC9ZcGqXZWpZvo
         r2nA==
X-Gm-Message-State: AB4q+uG+FUCWQOlavSC+gCRhfDxvKnAEISZEWJwBa9mApZeyhSfQY28x
	TgDO2ce6qbRtxFr+ScRfV5JpjA/mJOp1Wh122n6wGrhYbgbOpXlMbtyFMj+9WHr0tDEeVdWzIcK
	v11iubDxeVg==
X-Gm-Gg: AZFdTZfYMne0EGzWu3VPTNxkddMF7hF4aRQp2lUvW6amwrO2GaprCW6R/RtBV3QTPd0
	T0g935WPsirRp9c3XWQii9HnnlcMzz70iz4a7QWfEfnH4qaRr6tLrEY7vgxiro2nWoSxm9sWekh
	NjpSlH/noAJh6ZcGmENCpyRNpE//hBgIny3FNwiE1PBxWG/SwKCo4XKAQdF/0QxZ/9C6xbMBuc6
	5nsrdCOZWlwPgN1IHP39Oum9Oapp+BwRsk5QSbuzNdB8utSBJ9mL3GLpBImSRyjR39OVZAru4+Q
	/oGU8g7fIxRijKrQH/WJd7gPhZjSUUpw2T3qgrhOuVXJsGcnCQV4rEl5Ors9+Octy27yEBZ2p5H
	oCLR5W3zrivsocjpke5oVq0KuCEzb3kzMsjMNfmZ0w0eo1vTdQpp1pETKHpyGvVf2m82mowEuQM
	v+KpkCI5m9cPZuet1mQSjBRNxjmgTZ36boaPzDMdE4PcX3BYxaqnFuVnsn0od29vEZShDV09eJl
	jhERSjAKUBdLoJXonXWQnBxHh6vm8sgZV+iut/iqHRsTz2S4FohKVcxzjznUltBMv1dPyWWeiwr
	6+gAh1X1HEHlFZr8CVK0FhULIKrE3V5pxuHz5tsOjdCrIpQJ+KWZXlSEOFbgi/TRoVKZ91HkMC3
	9igvaTInp/1mzrpGaJsZJ0h04NzVsPo9VR9hc7DRpER1vhtkdJj0w6rs=
X-Received: by 2002:a05:6512:2527:b0:5c5:5205:7027 with SMTP id 2adb3069b0e04-5c56cd7cc2bmr304211e87.30.1797579320923;
        Thu, 17 Dec 2026 23:35:20 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5400dea38sm2294578e87.0.2026.12.17.23.35.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:20 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 0/3] avrcp: Target fixes seen with a car
Date: Fri, 18 Dec 2026 08:35:16 +0100
Message-ID: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two fixes in the AVRCP target role, found while a car (Tesla) would not
show what a Linux phone played, and a check the review of v1 asked for.

The car sends SetAddressedPlayer for the player that is addressed
already, and BlueZ then completed every player specific notification
with Addressed Player Changed; the car never registered for track
changes again. And SetBrowsedPlayer got a General Reject, where the
specification has a response for players that cannot be browsed.

Changes in v2:
- New patch 1/3: handle_browsing_pdu() checks that the received
  operands hold the header and the parameters it declares before any
  handler reads them, as the review of v1 pointed out for
  SetBrowsedPlayer (a header-only request read stale octets); such a
  PDU gets a General Reject (invalid parameter).

Asbjørn Enge (3):
  avrcp: Reject browsing PDUs shorter than their length says
  avrcp: Keep notifications when the addressed player stays the same
  avrcp: Answer SetBrowsedPlayer in the target

 profiles/audio/avrcp.c | 59 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

-- 
2.53.0

