Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798633131;
	b=WqT38LExmSsgooZ59lsY0Yyswj0rIssfSpEWKrocvfFdKhwY7GpQZo+KlqS2zLIOB5j9
	 JK+ifkBIXvM9SV6/vJncoYRqN317h0faaqBRWBzQcZLQiBmbRIRCV7IaDNMPMY3TVLcJb
	 SvPP7ie0EdwqrrFEiN/BgiNB2fV4gG1w1bZybjCh+fFgVwkSdABQjLOgTOW7xf0osxuVd
	 99xlP9uQmc8MSTz6T/jxGy+bun5sHVxOfuuMLHGWrtJ7ABoi+/48QgsL3HwDulVFDp4Zy
	 2ofsUys2VT1CjSGYnyLfOyLRBKnlGIy8z+JjwAgEB3LMspKOKMEUEVpfh4dO7YTSmug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
	b=crJ3/nF09KfyGDPcu9KFkqgX9UDRlMW3KusRJmbVqvAVPRJbMlKnQ0tSTNMQ7j+fluOJ
	 4JcfMy074qgCna6WjiTWMSHdHdcUwWbNgzwrdw0P2BW5bIdGqR+5gjUrjFWf4B3SHn872
	 pvm4uIDyClckYJRyaCi5IS5ubKbPoqV60vSjaWv2OAs3axJ4ABQqjBdBXNCMy8nuBl7C1
	 i/YAfXr24qVNYwLMCpho2CATZ7618vZaLrXyuNM4dOQw10vQ7tmVz8puSYHL1UvsxbMHd
	 PNZjC1A04hQYb1lLJKUrMR5gcsUtuKm5mLCzFNXdn227heIs53fvq2oJlaW1ZJ0VbPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMnicOBR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E386B606A68F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E386B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMnicOBR
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92650162709so14983466d6.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798633130; cv=none;
        d=google.com; s=arc-20260327;
        b=mCRn5YxU382JpALQTGb61ECLLSBml3i1dcs1RIQKZccOarNabW+W8NwYd70ItF6+Cj
         jBB4sOUBUWoo9exNkmNn8lsejRfSEiLczO7fSrdHBoTnWo6/zEU8GHl7mAyH0C15iq+A
         L9h7LG0ycJ5rW5rVFxJSR6mjRXuVf/bh9OyP0Yc0Vu5GHS5VlJA4hE6X+8vqzEQfa5ki
         eRhbhsD+ru8Pl+4bSrJHCpGrKpB9gRaR563Y28W5mxdvcwT3TTpYCBqcVhk8ts5oKKmA
         XytZHtRbZ+ktPqEuHBHvtwhGLtc9k/f6r9Rq/6ylE7t+KeaJa2oNH166ggKAlQeHrOe6
         qKdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
        fh=R7DVk032ifW2g88x133ZnL8SSYobq+0h7xVWU+6gTCE=;
        b=jrSA2dnZo9+/YVXpXE1lIUrJfPb2JHgDGRZONCfKaWkDPkhE/TwL7UqEA+rDg0hcbm
         5o5LJCoRI9jEA1uYHktHGPwAko846yFFueitdsAdnDHEvIgQexqqvG4OPoPQzowTDvpK
         jHRcumWC//3qNjNLjsojhISjok9d0nJwpXdbvk8fmGkUCsuCJ3utTrUA1ukc/0pddFok
         sVB3c2265W6LAlWn1InU2cVR3W3lWwik7tOogVuIwhwqW6MZ9hUGZzi1dUPuDJDGmJu1
         8qcGNIPQQu99fckO4to0TBP8L6fwgQ3+hU7dv9dfucSDvUNGgpK0tQdGWhGa3cLM7TBA
         T8QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798633130; x=1799237930; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
        b=iMnicOBRiD+xHSZm9JVUIYSdsDLCSoH6DZStk3dqC9xq/n58HWaPGFl/kS5oGTQZQ6
         2ojvOLHkI9SGLdMoXBmtA8oqo755n+j+Wx0ShevKeCjGXjRTpR+W5c5LiWuO/SxHEev5
         AxmGc8jEUIfSRq+QY2HS7Us6QOlV3NjIqTI4vX8WgZuatqz7NZPBvGsJb5JKh7mwHs/k
         gEFQqXII+VGykR5Nh6bvxYRmi1HpNEj/50s4bqEFA4rxhk2YIiiLL3N0Z8oloVPzTfbW
         oZ2SR+cyRiT4rW9qRdvN2dTvQe6wgckLyK1vujLlIshCUPLyKS8C5la6gWwXuPvfU/ql
         CNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633130; x=1799237930;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YR/iZ0zLmG6v39q/2gwET+796mYu+5ms7tJqvHOLC5I=;
        b=jNOtdWXRDTD0MInKQtlONQwkX3n3R0Fm2HFTCsLMwLFMWOckt4oxAl8m3fyWx93Ast
         3TYQKXyv6cBg6P9VfaA+JC6WtKuHtU9gCd3G8vrAH3MP4sTLkJjlWXC/idMd329+2oTB
         DRL6c4CG1WgXK5bgJEd5RClmyXiqVAzyamuNrWFAM5anZ3Aqe+otbbMWN3EbL7swizvR
         j5yMcsfkvGMnvGCkhCHDb5PD0DMb7axBVQw4vH9+Ug/roiHP7o+nxMOjlEYSyVV2eDLU
         KjBlR8INPYcC448YY2+EvXlIEzM0mljz3w84Hk377uoX8c6l/7vmhrMlbexFdN45tqtK
         lmGw==
X-Forwarded-Encrypted: i=1; AL+hErFCg1OP4QQtzJ42Qlr4MVzPE2QP0713pD+pmtUxxtJLsN63e86M0px0Ml7D6cQ+au/e+GuYaEFGt6ziFN6+4JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzzpTfPK1XOi5qqTEYM3eKl1lkU2nQLs5RJQAQ5cHbcPU8cfb5
	Nq0Cm3cTm2JFLqrxde+jeBWgbCW/O7XS3cCERDzh4e4DiJ+hMucDJwycNOyN92cJgUsXGSaZrGA
	4+zLemdwBbPp/vMT8OxWW0MsgfTWoucU=
X-Gm-Gg: AZFdTZduzhixbaG4B0S0tmHMX0aG1cALdd0JcjO5iw5Q5eSpYKo3pK645Xrf6YmhBie
	7LNpM3WclEaRJejBUXjn6DknO/6ry+Wn1djava9qSwD+OenESO19MuN97lRaAuv6e3srqmlB8h3
	3SZ7ZZOUnpuyEVthuHYnckE/kWAi9mHJTJII6VkoZe1b6IOFbyszVqR/uBK9vH7s4Et7BlS/kfQ
	yJKPNQRsCR48/h9uK2qVwDmfahQxeQI64KHorh9jO4wXW4W3Ae+4RBaJX5iXdNNPiuAKloVEZKy
	4mPH3N0c6mx9LF2uRKSUW3Q640mDDQdJvQz4wj/kc4dwacEmB7Y6zxCwxOJOlZ6OLQTHY6OQuct
	0Zno5qMhCERqYeZ1Rv9SGW+PsKGRLbur+Q0MSq5MOVOISbSIqaXjahzPkOw==
X-Received: by 2002:a05:6214:29ed:b0:924:79a6:adab with SMTP id
 6a1803df08f44-9249fd131f0mr612186846d6.5.1798633129924; Wed, 30 Dec 2026
 04:18:49 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mayank Raut <msingh2127@gmail.com>
Date: Wed, 30 Dec 2026 17:48:39 +0530
X-Gm-Features: Aa3M54pS-6TeShZSBCbIeFZ-Lw7x6Zi3fhklqVVgIk9cIJIeBq-aRsRnIcJBqds
Message-ID: <CAEsGsF=qbJ_28zJnP4Jzex4akEqO-XvsrX785ABUynKyEoLSVQ@mail.gmail.com>
Subject: RTL8822ES Wi-Fi and Bluetooth firmware in linux-firmware?
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ping-Ke,

I maintain a Linux distribution for a set-top box (Jio JMSC200A,
Amlogic S905X4). Most units have an RTL8822ES (SDIO Wi-Fi, UART
Bluetooth). Units with an RTL8822CS work with the files already in
linux-firmware.

For the RTL8822ES, linux-firmware has no files yet, so for now each
box reuses its own copies from its Android vendor partition:

- Wi-Fi: rtw88/rtw8822e_fw.bin (and rtw8822e_wow_fw.bin for WoWLAN),
  extracted from the firmware arrays in the vendor's 8822es driver
  module.
- Bluetooth: rtl_bt/rtl8822es_fw.bin and rtl8822es_config.bin,
  copied from the vendor partition (firmware version 0x311fe5e7).

Nothing is redistributed. But this only works on boxes where Android
is still intact, and it ties us to whatever version the vendor
shipped.

Does Realtek plan to submit the RTL8822ES Wi-Fi and Bluetooth
firmware to linux-firmware? If so, is there an expected time frame?
If someone else at Realtek handles the Bluetooth firmware, I would be
grateful for a pointer.

Thanks,
Mayank Raut
