Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798563337;
	b=C0HQGxVzPwnpz4IZs1fTMPW5b9hKz3UFK8BdiG1jEtRrKtYeroY/uEP5BnJzl5kz2p0U
	 3mqkSQ2uhefDuM1YGFlNrmRBieRTepy/RhNcVhBYV7uXL2cTZVBAer1sxDH9a4xLcUvGl
	 NDwd5FcLWTh/tOmSOX5rL2NLJrRfpVYbbhiDUHaI4lMZHsY59kOR/ELra6L4UDi6qdyZ+
	 n+gzHRjDrNYL/mWoIzdTZYlpOvVrN+rnsV8wWtnEVZKSw7Fzp46hIbeg5VKuOsldPsvQg
	 gjRUKGKkHV2gM/Gz3T5mmbcVFgF+X5j8gTMjBBYA3H8QZsC7boQ/dWtt10YEojUjqDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=;
	b=4w9eiRb1P4OI+xWh/yI1GXH2XBLAT/pPH4Cc/cIPNIt1pGHgCKLq6MgVJ/lGNlOPpJm6
	 TlZVyBBe09Vvi8DusLqPK61Gv3boxeV4E7RV4y+vBerDCorckGO0oSDUTAPTv0TQIG+xW
	 dQotmoC3wQ9Vx5ythufcJxyqTvf3wfP27NH6N3haLGElSSL70wvKvZqD23GMCzFh66hd1
	 UlAdsREtEDoXhy28TnrZO+qRfEAY5f8v4B3YY8lQIB/Pg9X8xb+HWlW/wMVzsUQb9aVKR
	 babxQpBumJ3NexqfJ4JTvVz0/0Sklr5RwydC1lqJBFrU5AbU+KEwyLYfCeUc+MrAi8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBxLJbQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADD9606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBxLJbQx
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-585faccec3dso3731232b6e.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 08:55:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798563335; cv=none;
        d=google.com; s=arc-20260327;
        b=LI8Lm/DmuEtKHrXE2UGG+iFmY2b2YHIv6/GC2zcfa87rDVmvIsbJ9hO+VRwzR8ebbu
         IfLxqwiQAl/CYryS+aT2Shh/hr6ksgjLAYvUv4ngkj0D6xliC4uLXm3qHnhgDVb9PKOK
         B1Bg+54asNLzEN8kPxyiKX+cA7cjknck7owOPcTtnc7bFdpYCLu9YV0WCDuujhEjnXhY
         MCStdRJSXnB0KWMGtHrbX9BIcVOCNuwRtTD84ByRdRJCf/plzMIRfUySnS5bhbBS2rMG
         xGlpYMlM8ma3ZtTqX8l3VZq/zEeiRloYYrEjqtHZ03F62wzqgTPzMzdS1cfx9GKrzL99
         hzNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=;
        fh=kQDR12DWg75y/Cm67NCm9xe+xFLLelWKofw/qtDUqkE=;
        b=jEirIBoH5qgd5HmUKmfRYZM7VtgLkk5EWSA2s20BUtIcQjwySBrIDzL0QGCHnFeHs1
         VWupFNBkiq2DKl3txycSYlQT9ZNAwpu8eLsgrU75TjhW0bYzjDujpY9IOTfJdTR0+med
         Ud1dWD0MEasK1H5ZiYUZdthE8J2kwJGYYTRRs+kGfgm5EAberarMIiAXIFAtgjitwcH2
         RI4cMBrLDiP93ea5n/QXVvcEZdf3RJvCFwyO/LlLdEvCmS50i9dtcXsFts2knaYyssgJ
         YPY9iMRL4ynnj2PXSOu5BAllC9pC9rLiywFnw/BzQB65u9uki61DhaaPsBmYYfGS4mVd
         r9ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563335; x=1799168135; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=;
        b=yBxLJbQxzwHLH3X8Jj/FUYUYR4ifP/tWVYRw+KVO9Ly5/FC6sIS8xbcTdn+xLuJ88r
         TNobHrUbl83stc+pj+eKkv9KCuvqokYCeibAP7hSpwOpmH4hyupIT3vTWhvNYnXn6wCw
         7b7iLab5Gn6f0kMSiDadYtgHG2DG58Y428yS9iIEWMPBfrScCd7wQeCVjD3fdDWA3fAl
         yUVYW3RpXOxs8SU7ZYYrExoixu2Sau8sqG3d/HXLC72ufS5ZaxM2PGnDOqVQpMij7eq+
         qeetXlfv39LhVjX5Q3EtldFk60YHu7t+Qq3AOCwLnVPRe/wKMB+71vvOi7TPW2QLxj5v
         B9OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563335; x=1799168135;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n1rV7MX3hHAixngHrXhS4p6bSPc5JwXpfviLa6McZ2I=;
        b=KbMJFDbd3RArEhrLBj5sUAS2fLS5JwZzS7dvzWDXCIm3FMyKFIYZZX5HwcFswhfbqp
         96047u/6nwBhvZLHreJ9mYnlwZuPSUvPlHQD8VobThxlKZw4JpVPM+u5skhH7BbNWNqw
         SZnhdEGVN2JYn3kqxcBVklyUkUQqyv7z+SvBERoxcYg5hrmg+hyI3XYgi2XA7Lt9mtmQ
         xbs7T2gi+vt3N9eUbMwQJmkQmsZj+8du3dLHGs7q7hbu67r7fi37hz1OL2dPV1oFIEDh
         47vFlBAZQkzSm9EzNw8XuD00hwHqhWf/Cg9V3ZDYDHHpco72biYMaXocp7ok2cRnQeEP
         WsOg==
X-Gm-Message-State: AB4q+uHNAMrHOO19SzeELDlpmityADhzz3raKf+9dILRXT2K31Lc5HrY
	JPN1fsxsSYMO8IKYoQ4SVtpouiH//Wn8Dqty5lelSHTwvxOkG6blr9mq+LUfYc8eAamL/X6fupy
	pwQhkK6+l9a4qsCLRCJuRC7vpwem0c6RHChiGr+7otQ==
X-Gm-Gg: AZFdTZcN+26R4eLS8FFqV6xxY2UugLipHePEheoUlWfS3M2V0qgoutuvQlUmtD24Py1
	gKxMO0YKzl7GOIlHz7bMKuVDfye23MAMrkN2TGW1D7AvaAd9WaT8FcWN1GrkwvTK73hew9vgyPK
	MvwQrmiKH/gh49NMpeSnoWYy94KObd28qpXFE8LuViTPE0rPqKrV9cMexpPHN+IcRmgNEJR5apn
	C/Kq18DPFxdKRpm59E3fbmBfCQGhiLhDXi5F+1xcoj+tmZaNpcM3NQbpqqjLqLoslK2kZjwbY9e
	3SrnzmRiX/AwUkf1Fd9BqxnBLO7OH4R1KxY6f1Rh2642AzLQ6BAzOPovyrK5GWNF3Wqql4ZYxmK
	OaAljJzCyph+hVNLDuFwarY3S6G4/3EKRj3/Xe3I7kZXphXp7yidrugmtfnRxeRHxslFz63vhYU
	vlo8zWaPueq+j7eAiX81oCXfaKrtVtUd1oAhp+XS/BRoKI
X-Received: by 2002:a05:6808:c110:b0:580:370b:8e43 with SMTP id
 5614622812f47-5899c4c028bmr19421569b6e.17.1798563335577; Tue, 29 Dec 2026
 08:55:35 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Pawe=C5=82_Pietrucha?= <pietruchpawel@gmail.com>
Date: Tue, 29 Dec 2026 17:55:24 +0100
X-Gm-Features: Aa3M54oHmpz7rZSjl5fkFknXoAy6h3_CNxnJLjUpoHFS2qGRF2tJ7nc5v4bSms4
Message-ID: <CAE+BYUjByVt8rZSc+HeTxPbskne9jB8Z_3G7zqSLXz44Z5zPHQ@mail.gmail.com>
Subject: Bluetooth: MT7925: ACL link restricted to DM1 after incoming
 connection, A2DP stutters
To: linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On an MT7925, A2DP audio to a "Soundcore 3" speaker stutters when the
speaker initiates the connection. If the laptop initiates it, audio is
fine.

In the failing case the controller restricts the link to DM1, without
any Change Connection Packet Type command from the host:

Incoming connection (stutters, 79 kb/s):
  > Max Slots Change: 5
  > Connection Packet Type Changed: 0x330e  (DM1 only)

Outgoing connection (clean, 364 kb/s):
  > Max Slots Change: 5
  > Connection Packet Type Changed: 0xee1c  (DM1-DH5, 2 Mb/s EDR)

In both cases this follows the SCO link disconnect, about 4 seconds
after the ACL connection. The laptop is Central in both.

This fixes the audio on the existing link:
  hcitool cpt <bdaddr> DM1,DH1,3-DH1,DM3,DH3,3-DH3,DM5,DH5,3-DH5

Controller: MT7925, USB 0e8d:0717, firmware build 20261016233221
Laptop:     Framework Laptop 13 (AMD)
Kernel:     7.3.11-300.fc45.x86_64
BlueZ:      5.88, PipeWire 1.6.12

Does this look like a firmware bug?

Note: AI helps me find the solution.

Thanks,
Pawel
