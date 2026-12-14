Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281334;
	b=qTUxC5U6ea+0JO2VVypzji3PFwyZKIKRpA5GqngYoHcTFham/8XS+Pj0d8jIazAMNPno
	 AN3c++vnp3Vpbz6Oq6pHTaCPrBNj4Hd5ZE4IE0yyV8567Aba0wz5tEZgTSRKZF/K/Kizx
	 BfAV6Dso1h1WMAkiLK+0HNHGvjt8Aaswz6uHLA+BFlyEn0c32jW2N/UeGgqSulTwqNPUp
	 oiJC1pPMrLOWy1hFECrvu2Z2IZyidsuvNHgBNfTbBw+pS4974/BGn05pPsDeDmhoAoZwx
	 EVEQ+t8o5X4aGwQftkXMlBjBWYIAkcvOQjfjTpIme61qduvgGjdcNJ0hdApHqiWYMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OmQQfyIxNrkPA+IB11YKoC9vDYhUWADm5OBUSdBLflY=;
	b=FaBgJ5OFEmJYvZw5dFlG49mX1wkDFMucd+FtH3EaaDp02cy/mgmK9rfYTiiePkoSAocT
	 tbSheXXp9X8xhNJZLSco6h/USwEjKgE5L0XnEDWJZK/+gS2Hx4ObSfSytAF/oVnOF7CsE
	 /8kD04FeQPK3xcYV8HaZ3bF16dhRpWOgzpoDHOhZnpgmJ3kZ2Qm46kqvnTfj3ev4J68IP
	 dLuDpKLS1OZgppxIqH4cU8z/9Wb2njbFYLDvbgxPsiar/FcMgvDCu81I5yh3riEn9DYTP
	 YNuTtVnwoXP8X3/Gu82FcIJmjp5frBe/lbxPT7eFG3DVG9mRZOD6cZz6aIHjTbZQaKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PK9SHjuT;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA22F606A339
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA22F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PK9SHjuT
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9907a58f14dso979148241.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281331; x=1797886131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmQQfyIxNrkPA+IB11YKoC9vDYhUWADm5OBUSdBLflY=;
        b=PK9SHjuTK6NAWOZ8wrWir/RV1hMp2eGucrl4vtqq4e4pQZ5r7lL3CglUjWCWUXgseQ
         UTEY/AwYka3KVx0K97s13sgUXvUnkaO+Xv3sFG/p10KxB0CYI/pOu3NjZiv3cc0XxbQY
         yOCXssLJWgXU2fgf+AceTd4Yu9EfB47bXMW5hQztthJmm9ltMSCWDnwen9xTZMruNyiZ
         IoB6Odppf38yCSzljBvjQszRlRXalZO/z2fNLtfkalKnhK8oTgc28u6j3SNz8zu7YfBp
         xmMKuZdEukUpuetFBz9xqSkybVxt/hvA0wU2tdE1riDt0FQ/R3n4SQphHgUXRoerO7Ki
         64qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281331; x=1797886131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OmQQfyIxNrkPA+IB11YKoC9vDYhUWADm5OBUSdBLflY=;
        b=Pb3v0ONyPxKsQZYoQ2Ihz57rdP8lN7fpLYWFWgGGx7zkxuM8qVga9IlQyUOpapJfee
         S60FCHx/Wk5kdBPTUbSaYOHi2ImBB69OoKBi424Xo6w3JpOhS1Cu2oXMmJYMbGsbSL1w
         f7RpaPO1MtbV59fqIJXQ/JUZbob1Xf5Z0KtfkwwaFqH0TUNTm+PeZAoixh3uaVXaq5EF
         iWlxgFHHSQTnHhWCKNKHJc47kGq5cgyKgu6Wa1PAT0PopGV89UMt4sAI3e8FZgQ72QMA
         tSyJYzDG10UdsOymOVnnRvwX5y8kSyR/x3M0R4Tz21VM73XJ18pgCU5/GAYh77NXDVwc
         FEig==
X-Gm-Message-State: AB4q+uECIXFytYHTfyX2ragrdO5h0JFhjaseUDp/h7Ep+WcLz37Q2mLX
	w9cT4IsyDzQn4Zqbef+ZcsD5ZWUh8DEBbyqcvg65L4c0/Quqz6y/w/SwNg8PbMGV
X-Gm-Gg: AZFdTZd0KOsM50siOJh7EzDSAtN+hGGRCkCkucrxzin/paXP+McYBh0telISQOP3XIV
	liQh/AsIOB8wODUkh29UxyM8maaoFfVlitwsqiz2RAJ6+wPPb7enb0PBY9JfmkCuYG7Q8eM9IdW
	ec/SdRLyiifAa1hxA71Rk3TvO1xr0BgB6GjRDsJJmObZYrEub1VN8ZRmx7mdQaPDbsk9Sb+qKH3
	DywYwo/+qu57UxexOApxWxngkMMVhzXWRoJYLahKvglvm1COD+uvIatt3pvC0SNn3AR8/uyiTOP
	AoTmXhHZcBnrn8/nuEjUV77A5+QgmTgesFO6Tt80veOiAaxoQrhY6nYTKM1sBLe1waXw0JNHBmf
	j/KbOuA1vcVSwmi9Y2Jybl4AedteRZ5NYmexvdeYAwUsRbTSOZYnJZDarhnu0aIsZHBhz7W0KC1
	UexF4cRcSmvJEg0DEU7LIO6p6VjV/0PzW6ZkUDS2RFhNeMoSchfWTkjxGeiHq1QbhN6ni3ryX1B
	s63H7WvXKj2hGG5y8Ic/bcV+e13fdN0bRDtKhicFeQ/aweV8Jc+BnfAyjsplsQmc7ogRXiTifHl
	CSZoQLtkgKdUMOlax7tn0wawrP1m2nY2Bis34j4zsw8senUbqTaf15u6+oLu9Z0vwzqKmBsXSQE
	cpsNSqxhuhBv14gOvkTH3TWUl5mwdSRYdWlmbPvxMioTJbME0I4zsWs4=
X-Received: by 2002:a05:6102:390e:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db8df42fa6mr3781810137.15.1797281330804;
        Mon, 14 Dec 2026 12:48:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993861sm2483456241.4.2026.12.14.12.48.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:48:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 0/3] Bluetooth: Fix discoverable timeout handling
Date: Mon, 14 Dec 2026 15:48:38 -0500
Message-ID: <20261214204841.1369990-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Expire timed discoverability when entering suspend. Cancel the timer,
report New Settings and update the controller before pausing it. Leave
general discoverability without a timeout configured across resume.

This replaces patch 1 of the v15 discoverable timeout and broadcast
sink QoS series. The first two patches let an interrupted legacy
advertising update be retried. The third fixes normal timeout expiry
and handles suspend without changing the advertising resume sequence.

The companion BlueZ series documents the policy and tests it with
mgmt-tester.

Luiz Augusto von Dentz (3):
  Bluetooth: hci_sync: Preserve errors enabling legacy advertising
  Bluetooth: hci_sync: Cache legacy advertising data after success
  Bluetooth: MGMT: Expire timed discoverability on suspend

 include/net/bluetooth/hci.h      |  1 +
 include/net/bluetooth/hci_core.h |  2 ++
 net/bluetooth/hci_sync.c         | 28 +++++++---------
 net/bluetooth/mgmt.c             | 57 ++++++++++++++++++++++++--------
 4 files changed, 59 insertions(+), 29 deletions(-)


base-commit: 9e5794dc5cbaf0469998cc094aa6c567e73c7484
-- 
2.56.1

