Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428307;
	b=JA+vJxATK9DRsc558vE6PWnund4fEoiYesnSYfQxWlDUNbzlfXYJeUkqHHODiECobfaI
	 53dW8vm8Et8U8SsEIYlc69yMrHt98IT1g3fOon4KGgtQRcvjumY3gJ2hpmxHETRqP+pnI
	 R4auAr2KPrzNYdlJeLQXF+3JsBaDX5UX44ubQiFi6ZZuiUVubR67xDGb8xjEjlf98z+0p
	 GzwKpH9uwVR36v//T2e19xW1G1MWCl37zCkRZ9A5Begr6d6kxPxK+JhmKZQYQVUmOLnBU
	 Tz94FTE+TogGN9zOanJ2QACZTdO7PuN5PKwUIvhWQW4tWHzHPfoWeyjBZFkXhAOF5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QljlLMLAGhnm6ECBBCTiuMHWNIzGUZDKRb3Wo9WhQHY=;
	b=IqGXoLpF1GMRdbjx5WqI0YWBwrXNc8NF+CX5fq/qEZo5m1mPYMbsD3l6JhAuHO6WjL8E
	 zspFpeGXHkuxHKxxOiypWUc/S5EcU+Xss8wGm2EZSvrLUtg6YijtZYdiCwbiFcHO+Kul5
	 +Oci/DdKieeSwvGWwhXAZAbvBM3LTdBhSGBYZ8/dXUAYaVNLKm5blIlLEuKHvGWMB6HzF
	 xySXRCN7yxpXnrDkXas7RfUJtgMkiz93BTMIe+7/Xl78o0usXU+xMO+O13aiZTTYSzIRA
	 8MWz1sGpEkDyQxGOrMahPwtsLe8kQSbc4gs9ZODx9ifX0UZ+0ZXK/DMdZfOyaFM0GBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=DUGpFDIk;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1B5606A327
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=DUGpFDIk
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1384101e87.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428305; x=1798033105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QljlLMLAGhnm6ECBBCTiuMHWNIzGUZDKRb3Wo9WhQHY=;
        b=DUGpFDIkg+xdgoaQMA5CxZL917RM4RAJ/g2yMlMQfqMXF/QcHIKgKdj6ZOyC6+ZEoz
         VO59ilua0KpKDK3NrRqrXa+wotlj13ezHL+ulByMkt2gwp5PnkeTfkUErSL2Elb2JVwu
         b57Kj2gglkZqRiSke7MGzMY+I5anKMxXhsYXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428305; x=1798033105;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QljlLMLAGhnm6ECBBCTiuMHWNIzGUZDKRb3Wo9WhQHY=;
        b=1hLZJ0b60WFI2ZXJcAb8yf3g1uCY0fDl6BES+Lx/QMbbT7CxXnDV6MkJ7lQ2eU9U8z
         xn+ctWzphB8NTsOW+FUsd9yLBPYpR/Uosj27H+smS84k1ACj7zN+HAGtB6pRzP1JOgWb
         cP6zxplEN1GYyT+UUAvoEEadQWVoW2czJ/dMuFXYJfQRu9g71ZHDepVm7FH7WQvXE4UK
         HkNiYxZglOqE9MTIFNcltESO6y4lsWs6oYdNeRM2ZbAbvqi522dQHUQFx5GN4ide3jy1
         82kKKSed74SqVts/Y6LGLJT827rSPm+YU1DEosqJbflmjuXPprcNARMOTdt2GtKtxTf2
         xM5Q==
X-Gm-Message-State: AB4q+uF01pzpgsLjFuyd/mLZ29MNUcJEMI3swG43zQ65xst3AxCwT3bZ
	AwPgyv1aNVQKl2eijdPjl3UJjKv+qkHYDgbqfsS9xuA5/v6ueyinsudrGBue8ICi9VB++VS70UC
	6OGyGxbiUBA==
X-Gm-Gg: AZFdTZe/gcNPbkeRBgzvd9a+WN/YM785k76Rqr9St4DqcdAAQn3/SlIgqj+/z4ajNW6
	ZEWppLSGeg3mAxNU8rg3MLdPTAf5Oij1E08taGH9Q2jivU4Li6YkAoSHeyNtNXgOMmc28cVphd0
	miJ/JXHCtygFmR3rgGryhKW3JlcBbFA414jC58/PYgr8yimhqs3pzZCs+LsTJf93wqaiVv7rGsP
	G5nETdkSD9LoS4CxotCmLiksxtN8yPQVc+waSRTF/fahELSo2uSneAtQKb7pyMbgdgPqxoHKzzF
	hz40uDbU+JE9+2/h8+MGPBZsv8MH5IrudWuwZ4icKECHTZRe07ZV26ubL/tdeCSseuR2e4pGw3v
	11DER8da5fcQgwqrziTfz7VQMvwv57q1FoAfFf5YSIg2aJeFzXLqc8tUh8UrtNEOir4G9L8tunN
	WjQcTXyCWRcP83jitiO5tZ53zWAgwP7MV/jWQ5gx/pBUilcdkIlydIEf2FLXzVkgJfwJ3l/UJ3q
	7qzwQ4z5SqWOVyTwjy4WfICi/fEqkmWGpbRZYTryeJs+GmaVYxjZBBbcaytstD50VX4ITGK+OuE
	w9J60jQu5V8+Clh0et0BUM/BzICe9RXRHhs/UNDNWf7ytCQ4SI+orEc2oGH0EPqXlltXyk8DOaB
	7/3toHHGxfqlai9jCxhPm0LltiL0q8tdSB9Bc/avlxAoLz1HIqO8Vdz0=
X-Received: by 2002:a05:6512:1242:b0:5c1:4552:26cc with SMTP id 2adb3069b0e04-5c54c035e99mr822793e87.40.1797428305119;
        Wed, 16 Dec 2026 05:38:25 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm6446171fa.33.2026.12.16.05.38.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:24 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 0/2] avrcp: Target fixes seen with a car
Date: Wed, 16 Dec 2026 14:38:22 +0100
Message-ID: <20261216133824.4013567-1-asbjorn@hanafjedle.net>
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
show what a Linux phone played.

The car sends SetAddressedPlayer for the player that is addressed
already, and BlueZ then completed every player specific notification
with Addressed Player Changed; the car never registered for track
changes again. And SetBrowsedPlayer got a General Reject, where the
specification has a response for players that cannot be browsed.

With these (and the byte order fix of Addressed Player Changed, sent
separately) the car shows title, artist and album and follows track
changes.

Asbjørn Enge (2):
  avrcp: Keep notifications when the addressed player stays the same
  avrcp: Answer SetBrowsedPlayer in the target

 profiles/audio/avrcp.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

-- 
2.53.0

