Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591047;
	b=e9eNNOjCNvZ0ufNl7/4884TpV7FOyESTWQblecg+o078L89DVdHlBCmqMTstxuBA/0qp
	 AfPICLQqcSUT+1SbSY63Dpoodlp6L8SkF3cLAgcfOWZ/UdiMy3p8v3g760ZNPQawd0nea
	 FSc+jmx+MDKlxtb1zmVDDDRmZov5zZtFTopZl4xT52a6YRHCixu4ME52vWcUAwf2hG6eP
	 XRYL0SK4sg9j6iEP+lZ5AYcLFDNvmPVI6YOdBk4mLcv1Jd67rsQ5d5R1y9qWa6DzqlwQN
	 PgH+IifQSQHDSMlUCFo2/T+6Hj1a9zMyKyFmWTZEg2W+MVbFdUGnUizp4d8Tdth0W9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7Vw8z15TqqqB+dCBGf/31LR5NJJrwCkEzwj9v+/urDc=;
	b=OV/8+QVUmmPIpQ/075uF3afUQB8XAr0cTlk6lp7lXnHEDJjHH9LMm7Jg0gu43Tz9CRh/
	 51BIwK01KGABM1AlO5A77m6kWKqfcHzoeG/H7SkkZi52A52VAZB0ehsoYmZpXMdZF9fIr
	 vjvutNJUUEO/XgIhhKgsR8brsEKRW0M5qVC+bNY972NPcyDwqQCHbQok6VFxphLbOSW3d
	 Ri0ApaUGU1mMNSDQMY1VrZNJrLxF7LQE5/oD49E//E9GzPmxIC3J+8zcTgET/kLG6+dZe
	 TnFbDsRaK8rp8MXlrfoXD2m6pMqFo+h2XoWtCzjMR+3iINIApagQBXs03CmnrlGk9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww0mh0Cc;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4663D606A321
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 21:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4663D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww0mh0Cc
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1692354f8f.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 06 Dec 2026 13:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796591046; x=1797195846; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7Vw8z15TqqqB+dCBGf/31LR5NJJrwCkEzwj9v+/urDc=;
        b=Ww0mh0Ccwftr4qxr2EmZZxv0V2bisryGlor4xCerc53L7Opfzj91mCX7Fhq/SiKW2D
         +D4Iicx2Tkaa+ZJh/MJ6Toj96CkhQv4UV1NC+ypqCeJ4Szs+9p+kl5oNRH70pVIgLSi6
         OfjOoIOX+kkdppvqamY1ILx3470vYZi6wrbrch83pWgY/mRZ64Rm3Br0MljKVxlvUAST
         yFEqXFsOkIlrEdjALW5biDVBigJarLgR4VLoB0RxqbC+DGx6GOKaFOdHy5+Mix5NtEbx
         qS+/HuaYxWIjIO0LJqa2RrDBHGIaxFQf9XsDAS+zoSjGx3YRcdyopjmCR9VM3zHwdnK+
         DBxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796591046; x=1797195846;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Vw8z15TqqqB+dCBGf/31LR5NJJrwCkEzwj9v+/urDc=;
        b=tK+vhhpLmeIzujmrg6ufpZZ2mioNLIGWMqRFR+QSsYRoO/aqMlQWDl6pwyjFwgarwY
         bBTWlptccMBbnPcQ8FBipan8mczxhpkO+OH4OwPKSjZdXpcYiDh1UeXzad8Qe849v0kA
         4xNA9Ap9r1w8mgrqTDKiUtURgLMDDzG81uWkcn2AWP1m7DIo8DZrUXweAsiLesBnOor4
         FXvr9yItJ8aw2PGi9lyS1kWTt+iCSoYcnSFWwXyzKn+cZ1UptNbOqzZb3FEzPks4y9xC
         59eRdLT4hQJjbc16RWhIP62cLzmuMOSVQ63DUsKsb4zG3GkUOFhcnbyTosXc1NylFWr4
         89Og==
X-Gm-Message-State: AB4q+uHiDC1Q64pmIheVGt9NRqgK5gvPzCvD/dZEMKw5T1JVTk3mOFZf
	XD42zMSVpKa2eJkl//VBX75Az8Rq4BpYMwGvE6DEyZL8BaUyYCEZLjd8
X-Gm-Gg: AZFdTZePgu+aieVtaRSuA5LmhwUvCwYPyMLlCKO0LEqQcC3LM9RCMi/bmf9d1EbH2K9
	1k88m//MPdG5BPneFie6t32Mdr86WQ6rari+97XNHO5J0doNmjY4pwWrjsbllUt0zDd3kNaRr1O
	dtnsxOl8lH8tyTP9+i0K9u0sAZL0OqqhqrKYg3Z5a6KNWPbNb4c2rWg0qIasgyX0Vq/CGcDgXkv
	G7gu6lZA/23M+wCbiIjbmsmSSfi747twqy7sjoY+z2FW3emPY5ZAjKGg2gXwpXcpLL64/P0oqtv
	nicMJJ+BIChnQzYuYuDtzZ/am2t0zEvCTL7hpBHjkQ8LTJWmxMuFcdsXwh4euHepC5dMty1Z623
	rA8/H9LJcX+DmTQ7Wtt6i2gFs+npL5yx5AozaKcQUFcJF2JPfvmyuIZbzHw9hrqsgRnyQhuaG3+
	3MQ+NpaKt4IYb7lX2U795ZNlTgSdViAeobCkWyudVdiaoj5+iBwCEw7nfFgflil0f2M2bDZFCm8
	7PckN1hy5Tdh6Q+/eZ9CksAZe5JPGg33UsFJO0+B70ITGpI8kOeUpMH+jzgiL7bRgNuwtpALOry
	toe5qmk9oPmMk7VPJ+szrc2B7bKFAEE16oVZjCoFMCu8eQp4nTkhbCll0KH+kMyndghrd0A8/Q5
	3GdfbXf9R9rW7kJrfc+s4Xr4=
X-Received: by 2002:a05:6000:2992:20b0:4bb:c87d:62bd with SMTP id ffacd0b85a97d-4cf4b1a5121mr18942797f8f.23.1796591045475;
        Sun, 06 Dec 2026 13:04:05 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm20222078f8f.47.2026.12.06.13.04.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:04:05 -0800 (PST)
Message-ID: <d2fa8e2b26271a41d8540ec44393bfe1d1187edc.camel@gmail.com>
Subject: Re: [PATCH] Bluetooth: L2CAP: Accept LE Flow Control Credit with
 identifier 0
From: Andrea Mastellone <artu72@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	 <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	cochcoder@proton.me
Date: Sun, 06 Dec 2026 22:04:03 +0100
In-Reply-To: <20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com>
References: <20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Note for reviewers: Kyle Pepper (Cc) proposed a similar change as an
RFC, "Bluetooth: L2CAP: tolerate zero-ident LE credit indications" (v4-
v9, last at
https://lore.kernel.org/linux-bluetooth/20261112023025.187702-2-cochcoder@p=
roton.me/
), based on captures from Nucleus 8 processors. It was dropped from v10
of his series without hardware testing. This patch is the same fix,
tested on hardware with a Nucleus 7 and a Nucleus 8 (traces in the
commit message). Kyle, if you prefer the restrictions of your version
(LE_FLOWCTL mode only, non-zero credits), I am happy to send a v2 with
them, or with your Co-developed-by.

This is also the receive-side counterpart of "Bluetooth: L2CAP: Use a
reserved ident for L2CAP_LE_CREDITS", which stopped Linux from sending
credits with identifier 0 for the same reason.

Andrea
