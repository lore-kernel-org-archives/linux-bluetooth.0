Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798005730;
	b=TaoTv4/OgOAbn6M0dOY6vu3wRVBkEBjb4a+Nt+ySWbJVVKV3dOGe9SDdTci8hloBsIdD
	 8zTjcQHpXzfoGobQa7Yn4VCX/76Fu+F1sy7VQOXMNJ0X4tgL0rA/SDCnqpaAITQNSESX6
	 Ckx/Ce5eZQWgWUlyf0Un9ldN0iFNWTqvhAsfE0Rlb+OQXnWAlMtODudgGycl3FD0Psaps
	 faYgTTOUzxaqInfv/U4D75jOvLDFp4Oxhu6r8iHt8PFPw0JDI/EXW3nxO63ceEv5TzYPZ
	 q/fTglfJA8NqXQAugItgvj50JLd4AKTSu+WGKSuR9NA+QGciBOOblTq/fdCe11RZk3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2zEmtYGckoBJssw89iMzJ2nopnCWCgpCYD0DV3BwCsQ=;
	b=W5+ArR5lBcLD55Iu1F/DsNP51CKUDdocNbUgq33/dS3/O9/9CGBBYEizOjmGgcuj7FDT
	 mVnuH+IkkxFx1t01dl4AcrJ2PzQ6KBCEBsqZfaDrC4dGbYB80NVUwCbz34kbhwVbOIK3O
	 YRIuPe08pJOFVF8ThwAwk0MI8sd1SuARTF9nYSuk4X4Snm8T/HmRctFFLJrVAWCXQtFsY
	 Zn5/thTnBuVlmMjAdS7r3tBdORrWhH6heqY0r3b089rmiP82HgfsU9lJO+k/CwoKggaDc
	 jhaIzerqI2XteJgz4IOiNyeHbz5wmiIPfIry7/+aPlgzgJ7y6xNG0ZXrkFD2+fl/mmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEvyzmel;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF753606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 06:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF753606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEvyzmel
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8791443e0so200299a12.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 22:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798005728; cv=none;
        d=google.com; s=arc-20260327;
        b=DBdQ67reLvuqDDyEzaXVdQDwydUcwTVM4C3rgQYl6sEsnIE6LMH/JVOrZEHOYs5VK/
         ivYYagtKSQErc+2cfGUTqc6Y2AQOnLJlv0RqjPKdpyH93SNCwbe7cHWPvM1EA+LL16MN
         ZAfPRsWR1hKs1SA+022tTb907XFJ6k9rlL6uQej/L8uJ2nWADPpz/muU3Do0J9pkalJE
         c34ghOImsGR+oMpfWoFlUi4QWg9L6kY7c2fjbb3Dr9ZWEwwHkgIKePpAhwVPuQ1rX6ae
         nYrpzgRJLMSHjqjXrih5Pw13Vzg+KQWxrJUMI3UGhc5gTnhYrgBzOR8D0ZY/L5GsgJ84
         ysyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2zEmtYGckoBJssw89iMzJ2nopnCWCgpCYD0DV3BwCsQ=;
        fh=3tFj/yq0bPDW1mU5QrQG1xuACd8nDcp/PXkiluOLKLQ=;
        b=RKC7K12jZFVwNjT3o9flv8bi1S70kQbLnHzh9Nb9iv9Iok9cTIRmVSalblN9aNmOgJ
         QxZ/+VLpnTjQBQ7iQ9pZP8C/0TKmZZJeKqIJZQMs/XAYQ7ReHKglVyGtkdmzZ8NBe/is
         Zi11wLPsP+8E5eX+4ZYbWpD2/YahKLEp3TgItt8/BfLO8QD70MyhuOnqVVU05841TeRp
         vzUqUGfKN0qFZ5Fzcoc6FVVbhxqKYETge+A5FIDm+1upr4tyKal92d5+IjBPJs4CglOi
         e2UkbFOmjYBCxrOdW1xqt1uWB+CoslVfxUqQrN7zAfz+Klggiq+wOWF4LbPGqZsCQlv3
         7tHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005728; x=1798610528; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2zEmtYGckoBJssw89iMzJ2nopnCWCgpCYD0DV3BwCsQ=;
        b=PEvyzmelEPfAhht82i9YUSqBOEBd3VT1iKXYRkOmpfvMgowy/jtWg10oL9f3r9EmEl
         rY8uBgfDxRH3nVz1ir24UMyQ1L0s28cDLU6Yji/N1f5zNI67ruVZoqWBZ2LUmNP/4zvE
         l26OGuH5baGAdcJhF+hjWwhEPmV9j1JnFnVlzHv43Sm9vF8DPoRnzXVYxNvY4lnjFrjz
         ooBuPPwgKQETVnoq5nX3DUJL19hRXd5U1KutFs4YkAFaVM2I5m4UGp0L46DzWXKnxpcx
         YZY4M0OOnIQIZp0PJbQbQVQ2uwewljIU/6p3hCiICW9h3830pcScY8N6rfGZ1o+EvgNd
         PiyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005728; x=1798610528;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2zEmtYGckoBJssw89iMzJ2nopnCWCgpCYD0DV3BwCsQ=;
        b=VmpMYWaTLeuHte8rejMDAtVy63TwcCEaCfSPFQwyHBRHMcF1wo5CjNH+yMsihaL4vH
         RV518p6hkUOgLgek2VjAd5kE+rfTbivbiUijU4Q94XrOWoRvjOvSFbsctfM/JVeh+psv
         1KWT5mBu9w+jOVWitcI5iAhr7eskQRAfGXauAwPSMYSFCcnNN3IkhpxHKK+8eZW/dpzT
         FCyOy3VebwjqovLTUmTSM+hVqKfZelEgRGhxQHe3vPbMoylCleMWgbwzx+xYXPfYUH9M
         gcThbR7LlywrBygv0vvbzemuaTRMS0+yCrsUYGsjOd7NvS4PxDIc5vogWOzs3vPmneoV
         btgA==
X-Gm-Message-State: AB4q+uGVBlGbVur8clylKvJtJkOqGnLMl0Fq245LhbIz/wqY6Yc07K2m
	D4HUNKuuCYZ+LGi0d9j289b1qhcIGe85U2+iLj4zQyCrIlIxc5Q/Wif6Ii+/UX3X6MWCtqZ1Ca8
	KmtYVOgJMWx699dLOyMS3UfMIBdahH5Q=
X-Gm-Gg: AZFdTZetLw6AZyDm8LlYJR2t9qUDV5TJq8UuJI1LL5XEZ6t1qdi4VfO8vWWolH9m9w2
	f8p//VM3trmKpWjXkWxGgFRNv3QqhJz+AUNNFBatUqCnxz9lkJRrqQ0OuAwxtMIo6UEyvq0Wvt7
	1CnzCfL6z5hom7CAjZF6WYJFiK312cz8Uu9ahhChmHPKC02+piEkqP7NqFadIaNW9zMeU/pnn8l
	jGAfJK0eukcteMYZMxgXxiv8Sb5J5sgHIWbZydEvTQkMSnHd2fp2QjtMMQVuVzSi439PiR2Q+2E
	lxuyv90B69AWr6y+m6D0mmF4+4OgVGPYZJ8oJXxUqo/HeqQd5x0nIl566F+xAFQS4ZCzqXh0+9m
	IknhMQRAZoy7/YXqexnn6j5RuuLQFSZZZI2szXJk3MStFH0wqP7x8B2Myt0DNJadSTs8gI7oVRI
	eodL/xxGi3l/iV/FY=
X-Received: by 2002:a17:906:24d2:b0:c59:97fe:642 with SMTP id
 a640c23a62f3a-c59ea4a0400mr331653266b.0.1798005727893; Tue, 22 Dec 2026
 22:02:07 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMuMMbpaW4fW8of9du4qtiCQ5AumNcXZ0ijKZf6kCBhEN67Tqg@mail.gmail.com>
In-Reply-To: <CAMuMMbpaW4fW8of9du4qtiCQ5AumNcXZ0ijKZf6kCBhEN67Tqg@mail.gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Wed, 23 Dec 2026 07:01:56 +0100
X-Gm-Features: Aa3M54r-gF4J9yJEzeetiBoROeTu3JFVUMfDXmxnuTC1NvK8HOIU-I3JG3jB7es
Message-ID: <CAC3RtN97cH-OQEwsv=_Bf3-V_Gcsi_5F6fPg7nNg+DFHO14FbA@mail.gmail.com>
Subject: Re: [RFC BlueZ] PAwR support in BlueZ: D-Bus API or PA sockets?
To: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Kazem,

thanks for trying the socket on real hardware. My series covers only
the advertiser; the synchronized side was left for later on purpose,
so your responder role and PAST do not overlap with it.

Before the socket I tried the advertiser side of PAwR over MGMT: new
MGMT commands for the train, its data and the subevent data, used
from the mgmt menu of bluetoothctl, in 20 RFC rounds up to [1]. I
withdrew it in favour of the socket. A train there was an ordinary
advertising instance, and most review rounds found races between
queued MGMT commands and the removal of that instance, one step
deeper each time. With a socket the train has one owner, and its
lifetime is the socket's.

One thing to know before you build further on the socket: v2 will
change the interface in details. struct bt_pa_params has a hidden
padding byte today, which becomes an explicit reserved field that
must be zero. I will mention any other change in the v2 cover letter.

In BlueZ I have only pa-tester and the PAwR advertiser of the
emulator, which I will send once the kernel series is applied. I am
not working on a D-Bus API; that question I leave to Luiz.

[1] https://lore.kernel.org/linux-bluetooth/20261211092645.139008-1-rolandschober1968@gmail.com/

Thanks,
Roland

Am Mi., 23. Dez. 2026 um 03:43 Uhr schrieb Kazem Firouzmandi
<kazem.firouzmandi@gmail.com>:
>
> Hi Luiz and Roland,
>
> I built on Roland's PA socket RFC [1], added kernel support for the
> responder role and PAST, and wired up bluetoothctl through a small
> D-Bus API in bluetoothd.
>
> I tested both roles with an nRF54L15 DK passed through to QEMU/KVM.
> From bluetoothctl I started a PAwR train and got replies from a badge.
> Then I switched roles. The badge received the DK's replies with both
> direct sync and PAST. For PAST I had to wait for a connection parameter
> update to finish.
>
> Before I go further, would you prefer a D-Bus API for PAwR, or should
> bluetoothctl and other applications use BTPROTO_PA directly?
>
> If D-Bus makes sense, would you extend LEAdvertisingManager1 and
> LEAdvertisement1 or keep periodic advertising separate?
>
> Is anyone already working on this in BlueZ? I'd be happy to share my
> prototype and coordinate the work.
>
> Thanks,
> Kazem Firouzmandi
>
> [1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1-rolandschober1968@gmail.com/
