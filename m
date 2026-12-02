Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224669;
	b=TtRvzR7/D6UDzI2622SoZwm7l6ZxpUeAkSsQE1MxD6AxtXSRF6YvZ5sgpxQSc5kqvTUH
	 XDPl3ka+jszCwsnWvPMf29YyZDxMLwzTekp8r+MyKcl9IGQPRF2RcveZcK+Rzeccg73G/
	 fI7OH91r5TONtXetya36+nQW59vXObItPB4k58KYVVqrL3YYehdDAZA+GnGSAUkmOX9eO
	 mpP9eZeYnqLhJUKEycv1Cs1SZHzzTCDGsWKBpt+TnGYI0zwv5b+e15ShGX45nCWI7SGUm
	 J+7b34Wln9X7xUV8kvaQCyVzu6RiLermcfRP1VrWNn1IK/slUNQSM0JFN5PXh+q3PYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mdnlMLlwTzfiwGJRzclqLLdWwqGqr2ms5z9rVwZBmMo=;
	b=QdN4uDreJeG7VikFVTakbyJJ5gA34Q7zQkd17nLwFrdlPiayF+1A8S7Vs+nMKm2xbUTl
	 yWzwpoRh4EZGi9bV4RyGC+V4JqMzonS0nzm27PyVK+2SbpjtzXAEeSwumUHpfVVfVZps+
	 mycEIwvjvCLT4FXBp9DcrcZKbxCtJ4PvdHom+axV5ZYQbPOIxMzRXNj9nYU2FFk7CoD7z
	 1VLl22roC/1lXhs7cOOFJefbsbK/tg3FvdPSTQIXp7iI4S8L1EcLDpDZaIPH6Yc7us1lZ
	 j6rcvk43IRQETdlkiGOEQo5AwiHmZSW1Dz0oGRH/knpj+bTrbNTYA0DkseAwVRDTuHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6dW24NH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C01A606A32E
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 15:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C01A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6dW24NH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so67724205e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 07:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224668; x=1796829468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdnlMLlwTzfiwGJRzclqLLdWwqGqr2ms5z9rVwZBmMo=;
        b=r6dW24NHkCG4wtJUfK6RH/VJ63K/Q1FbrztdWHP/lW1jYFlPKk6sQKns01zPUloRGA
         NiDGVC8r/JPur0stN3epAYCP19MMDWjKeoCIcL4nTK5avjjKNKeQwaDXL2xTO2MmmLbu
         5iI2LCXSDPqeP/bmPqAeI5aDt/QShyvHLtAXFJIdazmN5iTTdxcfIX09T6oZWMv2iu5q
         vNatRYIP1JSkXW/5NLDVCcnl7FU5NtJ4ILCP4jSyo7btJYNs5DPSTmA6QyjcHEs62MOA
         l2a3Ptkb1ZL21vhU0ypyJJqad902hguNwCPyDD+nDQvMoXTkZPh+tIlfs9yyABpbN+to
         Gfew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224668; x=1796829468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdnlMLlwTzfiwGJRzclqLLdWwqGqr2ms5z9rVwZBmMo=;
        b=opH94DiCCxb16aysiGri5eeVQnBIXRN6ozaOZc/9rDD+7by+F/lxU1QBWgxFrGTmCM
         sp7ttrmeWFu0phT9DVo9dG9qe2kVxDo7+4rIqYdqoeTMi+NUuDNcFJiMJQ24U5i1FmuB
         1ZiVdhHRnG0LQN9gEMpDJxv9uAKLl+V3ulFtVWH+rYQ1vWR6/skAR3GWrYo4CkqGt5o5
         fZgzIcLD8jbJ6EPEZDNKudiZn27uxbQm5ELpr/fxvJirDKLFwfdXqH6JBASpyo2OZyyb
         xtDsXIngtyBG7Mn7o+aZZQmDoNAFm0iEdkRkcxXzi3Ykyey/diejeAyD2HiQ7TIdMBaB
         xksw==
X-Gm-Message-State: APuU4Z+HK9c9pZXgHHKZUAMaTcV8j+bJ1rKLyki9Qb1SRY4XILiizaWo
	L04a4PTYr3sjSVgJhmuGAthKmCxZ7Fvq64IQCM4jX8t1nbR/ZJJVn1ks+lp6wMy4Pdj5xg==
X-Gm-Gg: AZFdTZc7uNEcV2/Mxx/o/1R1l9bA49O/f10JBXOQVl0C7NC+Vrbr7jxNE8jMcK2Og9J
	LqwLc7EFWS6IijGXaiBM+tXbHBIcnfENgAEF6XUKFNAlsCHxXc5ABRQfpwOL30+30ak2cMnL533
	vL1tpG4pqBTZOpBcq3k68/XxS1HUerMaTJabEbv+UkLNx8Nav0F00vcELgKvjCG38hQQ9EmsqMg
	xJM+djKd6hCMsxcMe3IFQ/wiq903BXnauMSWM9N8Rk5Yqu5Or1PuDn2Ar2m1Af5gQQhnusNme7P
	fSWRlsSZK26tdHRbAsLSgZyVgE15MfcGz690kE1PyEMozG7E/963zwai2Ni9zxKycjjdqBfD4G0
	AhVQIgLKVnDV1uDMJ8BXdWYzH8/SO3cL1p7b3/IO8fZodUMRYgLUDtnIyAVdGR1x65ujszUpZys
	AlkMOqa1HB+yCEmJ3B3Pz2FKrgWXLGb+udkLKoQBlzzfUs9vh4NSSHZ7V8CKMSUS+nupCgNJj4H
	FuZw3uWrqjKA3bNgyJaHRYs5ylj5cM1iZvl5prEoONUiqMWPWxr+0HwSaoU0hQBiHl2CmY/y7VU
	fTvtdVQr1o32WrIDeuuYzQGnymCfM1YLju5f8Qyt7vjXrZmjwitd/4PZwIlejzakdC7SrRL/I5P
	iSDfLA2xd/U9M3iBLWtPpq3wot5jSKkVJhVt8h7u1Gfwx/SPC0mFGPJA=
X-Received: by 2002:a05:600c:3b8a:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bb88824fc8mr835182895e9.34.1796224667812;
        Wed, 02 Dec 2026 07:17:47 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm27914093f8f.53.2026.12.02.07.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:47 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH BlueZ v3 0/2] Fix mgmt endianness on big-endian hosts
Date: Wed,  2 Dec 2026 16:17:36 +0100
Message-Id: <20261202151738.1146722-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Several mgmt command fields are written in host byte order instead of
little-endian, which breaks them on big-endian hosts (tested on MIPS
big-endian, OpenWrt/ath79).

v3:
- Split the set_blocked_keys() fix into its own patch, as it is for a
  different command (requested by Luiz).
- No code change since v2.

v2:
- Use cpu_to_le16()/cpu_to_le32() instead of htobs()/htobl(), as
  requested by Luiz.

Nicolas Thibert (2):
  adapter: Fix key_count endianness in MGMT_OP_SET_BLOCKED_KEYS
  advertising: Fix duration and interval endianness

 src/adapter.c     | 5 +++--
 src/advertising.c | 8 ++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

-- 
2.34.1

