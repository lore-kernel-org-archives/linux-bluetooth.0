Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061808;
	b=XcaS+zAkk6Qe+eqY86y3Iwn0yAqdUiqTF8LvcKT+Z0fSdxi8nMAVemsNHLbppr3mNfVU
	 AkViUetpUrvqTleBgI9ErrneMA09aTHL6Jim3R8S/M3EMltwz0e9Q3UV+P/fYGtiR6Yd+
	 Ql+nkGW/NzJBx2R1dDWP51tRtweV5BzCwvRiIOt9w54uc6Z0A5xp5zPH0IVO9SMkfzQiy
	 kI+ElpZXCiAZlibDDbiKs6yscs0A4L6wWfNg5sTH2Pqa9NM1xucFBGDsXOCejq4uU+e1f
	 B4HG+ZMkFTenSmbcK0KqSpkAv8llYenCtvB7vwGwPGKbxDYx/m8WGYdMvBgi3rtkSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=YBtjnqMjHd+x44azZEOUFmD10TVWbPR7Z0og7hnIPDY=;
	b=YJNhzmv73VDa7Cmmvdv0rqDWl+vacy5dt0WoiCdOC0ISLU9iZmnAqg4HqUwLHOp2sIf7
	 5mTgaP9JP/wRO0KkjvMSU/RiqOOduTU5ZkjSnbi66KS0kDk9F8eqGp4mMk/FYDnuoIgeM
	 AUTGv+xDwfnGjCkvlLlH2HLyFu3pFtRSe/uSxpu4yrBff8ZilZxXhrACvhcmRHFE6SWDm
	 FbK7vwgS24EI/sw+0TGv0LL/U8IihwRHmNElORHoasqU0+n/Y2qBpG5EdegRb9esHqF2a
	 M27+Qnbr8gLYQeY9s1I2IazYQNa33juyoMzApUx0d3xok9A24wyFiHiTalZrOeF68Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0OExbiU;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A496606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 21:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A496606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0OExbiU
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-580417d2c44so1282522b6e.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 13:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798061807; x=1798666607; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YBtjnqMjHd+x44azZEOUFmD10TVWbPR7Z0og7hnIPDY=;
        b=K0OExbiUNI8hJQDuSjqf25Iz4y5T4T7F2BBmFXr0K97TuJVXjp32UoETlFeBAtrixp
         CWsU2OT9pKR1v/gedb48PCfRNPU6zwPRCI5wIOcOY8PhylzkawNzHK91TYP/414XBGB7
         AjHTeZ53hu8Usoi4vJTe/swBawp2T5WR/AUsGLQpxft/DUHJxu+eolHLR29QM22gv+T/
         m4DtrbGy9y+9DORasbZxgnFqwhWMKFYalQUFW6S9TPJjGh3DHg44tLCUcBFVRq2BIL4Y
         iK9pF+0chO1M5Z/l25E8uQgiH5qvr20rNhIK8NSgJ3qzC35VLIOhIvJfIwEqzMk+V65U
         tP7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061807; x=1798666607;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YBtjnqMjHd+x44azZEOUFmD10TVWbPR7Z0og7hnIPDY=;
        b=r3lTOG9q5kRM0waeHlIVGax2KbNG4QOgVuza8qWcHW/4wOV2jyEXmIRGYWxy7GSHrS
         ruUYXhLP4Y6AckcsRTQwHsfhBX+4jA3eVPShuV8/yQP77WVCHKa2P6Yl+uTqkUnTole4
         d5nhv9714d1sq02XgetXLvb+rmc67wACeK25APoreX8J3Lpvjnw6OWPmUVz23u7Jcp3i
         Jc9QCMG8NEZu59SF+WaV1tJiB8PMvV4iHIKJ4RP1gTI0eWI0xC6vblWBC9BekV+SAvxY
         qeRo0AMH0x6zlV877NmYztinU2pFbQuOK2e2il9VH1G6MRjvU4ioryr2l7forpR/JtQ4
         h4Gg==
X-Gm-Message-State: AB4q+uHbOKSsf8P/+SIjiEmq91C0iFwtt3BPpj1YVplxP+50Ce69gbKJ
	nrLRm7QHEhX4LWHLwHCR05q6lt5yZXdmbI6RY50+A0NuT4MpEdHWcBlnEpkhT/a7
X-Gm-Gg: AZFdTZcEo+hSblozj6KgnFPc8accIvWUsJg9IGs5j0Roy6pdtqC3fgfQhAuMURhpfwp
	UuFQuiSQ2TaGNGvQumTaRJZHW4a4d3e9Az45wiaG9Uj4nBu0GfieYu5lCfGhf45jpNn2nnWEPXE
	CCiYclOMZcGHopx5JhgFUBQm6ihjIeqnwOZa/MBcYo/XevDag958cdmh3vs96RM+WD9TFTu6z5p
	DwohkSwfbKSHfSG+2m0PsmBNPjK2cn5MGWyDn3PIz3HDeojdNd5G3OwRPdeL/rs8yHHyPLAJ74D
	BMx/21h5bB+xHuvOmksjqi+dq7wh5XvOc5KIT9KwCwK5zYMf0ZPVlZV5J0XaONfntaK0P6NBKB2
	DeqnGtoH1VAZCypV8/WyRpujqrWGnXgMLNvEizvnE33jGJT43uxlaXqM68MwDQ2AQCw/pMjZov+
	wmnJcCFDhwTAPiEmG60zt9canBf8EvzL/Rh4nY+2huY1pr6OlE7paJM4sKY+zF00lPA6jbUI515
	5zWDBlbKtLeSLyBn742a2kwdocRGVBrFPF3EsPbCnCv+wWZKMia+EXig9laPCWDE/g6s0ZhUaXj
	rUYdREM=
X-Received: by 2002:a05:6808:4f24:b0:4f4:3790:65fd with SMTP id 5614622812f47-589a2d3fe23mr6106749b6e.29.1798061807505;
        Wed, 23 Dec 2026 13:36:47 -0800 (PST)
Received: from [172.17.0.2] ([20.84.158.52])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm10237354b6e.13.2026.12.23.13.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:36:47 -0800 (PST)
Message-ID: <6b2c3eef.a7e90d4b.1d7f70.427d@mx.google.com>
Date: Wed, 23 Dec 2026 13:36:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7171536677107790378=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: Fix GATT over BR/EDR
In-Reply-To: <20261208132804.1892773-2-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7171536677107790378==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       Fix GATT over BR/EDR
   Pull Request: https://github.com/bluez/bluez/pull/2997
   Created:      2026-12-08 20:40:09+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============7171536677107790378==--
