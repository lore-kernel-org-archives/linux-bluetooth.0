Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428314;
	b=tfImU3G8NT51BG3jTowYyDr0gSpEjDMsIZlin1RMbVPlABWgDXcnN3nHXxq1LRyBWUvi
	 MaXQAGBcf41SMXu5AQCxmxPE4srJQIaMthg/ZDzBVp1aSCYaPUAMSKRLvpWbRq9Xl7JqR
	 d8349jg98o/Sej6RVCpntIq2qdVihvA8GLjRqZrYFAvcpRwgyO9TutYM7riWqpTwmOQDE
	 hfIPnoRob0gn8Raw5m2jyKvNnSOP0B4KJf0XbbOFl1Ox0pUuvM/Tvsclbm4oQ9vvu6lLG
	 P7kslwKhUx+e/z/1GfgZVwXzoyUHNhTBHTpIjkR4lnEkDvwxrJUVjAYF0MKy/bCY1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vL5UCe3E869IibT1jp5am7rMCiYr1lnY/ryr/Yvx8Y4=;
	b=CoGS7P09eoSS4VvrXpVUvlNZiwBPriFB1EIhQLojVH5K8ihfWY/xvgDgxjTVWfN+DMpY
	 HiRT6A/XUm/e3R1kNe7/miu2vKjjwTj0qQTOez0wyR6fxHXB0vrp1PNiHMcq0reHly8+t
	 y9QXFe2GznUBbhuNlLaKQLD3sJoGIlL7vRusol03E8MKxF+6JYyZGr9znn9GRuJ3WEtYI
	 H1Ewm56mmf7YN70Dvdp66IgM1zaIGR6xR7inb4qVzIJVHG0j/Tiu68mp0KKQs+h+m44pq
	 39KSuoZarZW52yz6jI0vWkA+IbKQNct672aHgLNu1zuOtPc3qB6OUFgk4E54QtJ0AYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=BzMjuYNp;
	arc=none smtp.remote-ip=74.125.230.75
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com [74.125.230.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB04606A32E
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB04606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=BzMjuYNp
Received: by mail-lr2-f11.google.com with SMTP id 38308e7fff4ca-3b03a8807b1so11066031fa.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428312; x=1798033112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vL5UCe3E869IibT1jp5am7rMCiYr1lnY/ryr/Yvx8Y4=;
        b=BzMjuYNpfiA4LbL5Armzcu9b7bodCbnTUGjqxyjBEN91KCs20HDmfE3r0Nk3wOkTk7
         EKJEra53464qCmYXsNvjeTxSfzNhWqmUdhJVxPKXD2rONU4+h6ix9VO2O1THJQqiyaNS
         6syrdftwf5pAM18c/q2mDtvnjULw89fhKntRE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428312; x=1798033112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vL5UCe3E869IibT1jp5am7rMCiYr1lnY/ryr/Yvx8Y4=;
        b=CtWIaKi79ZkjWtehjOcHpiquVpoQOMCftqrHMTkUqVQxVkL7YL/4Hm2FYps1V4uAeU
         9DdnWWlVceZ10GR9iZ1gYVemcA4+9Ye/F56hdcDEf8vKvkj1nkf2TyDkByVOXMWgzHdE
         /0uz3SmAr5A0xJeiz5RZA+UtA4GRDINYG5QJ5A1NIoDgyS+mZZhJxv+MNvzojQcqbdnJ
         yv+ET9eyJ9MHgUuk87hobtSyQX0BH9qt33efY6iB9A7YH6j6Kq1Y6YlcjeyPg/Wtggcs
         bIae64FO/ibNhb4OeVxlFBzNPBEIANRuGtEM+kc4D7Lz7oBJPpRVe2fGEn9WHYa20Hm8
         HOfw==
X-Gm-Message-State: AB4q+uE900mUSvsBIBz8SIpP3C2CMvWUA/T7KSyOp/lUdEOCfci6hRJp
	5ZQWoDKFWkdNzH7bn6/CUOyMfg8HwwWwDnqRXLwPgppPij0gjUsODOdDENU/+MMNPJ4bx6EhtEr
	EJex511QA5y4d
X-Gm-Gg: AZFdTZfYvvDBroHKXZA8Em6EYS9JG90HFszAA+JW9ImO+2y6WmtbiwQK8CCngJnEv6g
	HJgLcOegf+pfEh6gubwWjvqpeBNoUh3/qj0PKPH6V5gttb7fXhHHphSOuSssvxPm0R0v3e0lTfJ
	xj9Z7Muxkhd6kK6N/+7Kl6oaA2HVtve8OnJuGPRfYYOuEVtGqL4Bz/Izm10TsxKOBbr78zM26D8
	bIMNnzlq+gKoNYRGna95zJ8HSZHQMxg4VkG6RPB/zBYthPRaUvpnakgvYGAnQmtZuYOjMiP199H
	kt5J1tpXlgagMQDhfnFlkBxhJPes83SQKYBypH3G3wCULW8RiJ1EyHJIIbV3/IKe5BCsbpzRGcj
	Znt4QxhPh1dRqYppGCNwWqRo3aP3Hjw/FEvUKkQtZOPlTX+TIHVHFd4U+v5/kn5jJ8tgW75tWT2
	Z5p2itfDyzfDe+5vJ6wWBArRRFTGkyTMw6tzCUnOuGtt1q01gAMhYcvYFZghF3LiuqS+4t1yYMP
	H1x8a+TXV3OZ9q9BNWnswaI8yQ5SxM9XPfee4fX4VnMSuRP91akwRL3R38LzZk8oOUZCgUE19Xm
	FaQHBVx+oeOdnkeIAGSxXvjE/T2YIUr5NDvXg5odG6PsBYDFNWDcnA6/PZ40KTdYwLmq1xH8Wmz
	8rVqRMpp3toV82AV6IyUG97Zxvc4b/Q4nUvfN3AwrA7erMC4FKxUx8p8=
X-Received: by 2002:a05:6512:2458:b0:5c3:7a30:ae30 with SMTP id 2adb3069b0e04-5c54bde0e8amr791849e87.15.1797428311912;
        Wed, 16 Dec 2026 05:38:31 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5402723f6sm1219368e87.3.2026.12.16.05.38.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:31 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 5/5] doc/org.bluez.Media: Document mpris:artUrl of players
Date: Wed, 16 Dec 2026 14:38:26 +0100
Message-ID: <20261216133826.4013638-6-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
References: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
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

Document the cover art of local players, served to AVRCP controllers,
and that bluetoothd has to be able to read the file.

Assisted-by: Claude:claude-opus-5-5
---
 doc/org.bluez.Media.rst | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/org.bluez.Media.rst b/doc/org.bluez.Media.rst
index 1352a822d..ff79dd357 100644
--- a/doc/org.bluez.Media.rst
+++ b/doc/org.bluez.Media.rst
@@ -91,6 +91,12 @@ MPRIS 2.2 spec:
 
 http://specifications.freedesktop.org/mpris-spec/latest/
 
+If the **Metadata** of the player has an **mpris:artUrl** naming a local JPEG
+file (file:// URI), the file is served to AVRCP controllers as the cover art
+of the current track (AVRCP 1.6 Cover Art). Other cover art is ignored.
+The file has to be readable by bluetoothd: with the hardening of its systemd
+service (ProtectHome) that rules out files under /home and /run/user.
+
 Note: If the sender disconnects its objects are automatically unregistered.
 
 Possible Errors:
-- 
2.53.0

