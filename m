Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983096;
	b=tSBghlG8iw0/9+19x4T17XGGLviAr27o9v37oBQ8RoGjda+PBZgLb3ZlwKsXS5V6uWq7
	 j2y0vTecY9kPDw/tqMAdcW1jsWykTLWlwsiQepCyOOg7UoWBGf/7ekwUS3gsfc/u8BRv0
	 +LTDLBI5rj8+y+CW5QE2qRSyq2W+ybPuTfM7AbROr/0+8hQpLaNPDgs9Z5U/OL+Qo1bNq
	 kckA6/sJoD9TwQhomVRg2FjakZcuk91wHTpZJPdw3VWNFvieknDsnhvEcY6h8dlmC5LQY
	 qp5fNKoNWsVjemyqZBgxXuG9osUGJJrcF4wyFYiyDNRhUt4gr7v7Gbvi/D4webShE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JWVxt3Ogxvzdkahbawarq4cnRuDhaMLWcTlni5T7S2A=;
	b=4xx4JncrB7HXDfNNlbWtygnNKBbIripYqwS9EDWgiAFFJlYiMy9JxIzghiU8iNQKf7rt
	 ddiDPfnfG5mplgM/dLj61LJ3S/wHxSizM+vZMVuBrpO3gBGHHM5A9aTQm6bDDfx83gvxg
	 RqCYkBi2zEGvl5BF/JR7mY3GVw9ExtuKRqX7wam2d8HwMWm25tPrqL0R93++EDjiaTLEX
	 x2F2NnReSaXIWM/cuEVCpqomG6J4KItKOBJcuELZ9f/PaOLCbdRrDPvUXIth/pBQGspme
	 soUq3GQp4i6hNrfmusLZTR7+rz8kV/G+IQWrCac38X9BjEcP/T0/vZSayR7TVU6GSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zg8JWUh0;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7A4606A685
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A7A4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zg8JWUh0
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1991bec28so180457a12.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983095; x=1797587895; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWVxt3Ogxvzdkahbawarq4cnRuDhaMLWcTlni5T7S2A=;
        b=zg8JWUh0p/aGyHV9c5P0DluhDckXBGOxREtMhZsjQnkjv+Y1QM2zlcl1YbjIiP34QK
         TLhPyUiu5UmHFZtpB/2akxN6WmZo9nwRKttkv5f18An82wvtldEqOGuM2+lhvSNNXun1
         8uX34UGYJNvZiSKZwCiNp3+ca0abxdBsbgW4MCbXbkpXtCkSaa77yPY9WrTc8COt8tXQ
         bEAKL8sW5ZV/spbkh3m3f5W29Pg98skrzWa4ou8AqFNdzO4z+eybA+Gn2F6pw/tHPr/W
         mgSiHO2h91inHy1/o7xhxXr8OHDCkxtmLe4EjEHqo0ayxiwPSv+VNa1qGZngoqJT9kSN
         ZY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983095; x=1797587895;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWVxt3Ogxvzdkahbawarq4cnRuDhaMLWcTlni5T7S2A=;
        b=n7kUs82dlkzp4FXMshX1Xtipbo7rElejRZBcV+FbwJFCQQKY4lNlBRinGkm6gl9Zk3
         zPZ8eLzmCLZ+q+bjzVAtLAL2QqbgxeNkjoS3T2yfRN1GLXvs9F47m6pSp+XhnEtEqBUu
         h+xKQiYyUICw3pj+lW6oPIa+raO2iLFeMzovHliWLc42B+0CScptEyimfRmVLHAXpRLj
         dYe/PMNyCyj/BWejMPCD0FzDK8trY+y9Lgatd3iDixoPFi9lr3YJlhC8p+s+H6UiLtxx
         B/r9a9aCtxAyVjqfe9Nc6nthOTj8VHuOVVfZSEahDAO5O3F9F+eCacrA9H69UeNg1d2H
         47zg==
X-Gm-Message-State: AB4q+uF+8gVxUBmNZTdCnBm8rksnmynpVJLdwYqdjgZosuDSXhqZI2oN
	KS1jErTuXo+FOfgBuHKCxAaWhOaQ+Xfdoq8QAgn9mAhEJF7VHHeS+FVJ3Vgxl2/AzCc=
X-Gm-Gg: AZFdTZeq6QtMvWYJg2giEjIpWW/PeU1tlvPPP2wkY3ia1M/8R1Tu4pV6qadRTrLeYAI
	8W9L9uCiSJDrHrKnFiDjMnV1LGYpHGBfRH19FWvvnljQh5YTnZ1dLO+ej3uuWmaXy60UYPrsDk4
	9kEP/I8M8m0yITgE0MeF93egs6K+jD6g1WuAA7QmQa9hfhpsv05o2v+oAqSTuutn84t/IPAYjAU
	3Pt5d1AmYMb3sOUE1QSN1qPfZCOhvmmCnZhMsE3C0mYOz4JMeOq8bUrNPQ+CZQgQYMkYPU8CXHn
	YfQsFNUyvI/mvmHJGrITKbop1AvCq06SeQ9ou3qZFbAOgvXkcGVfafGRG6IDBOXEA850e5jwBTr
	UJpjR+6N+3n745uGoppDCoh8GcvLMmmnwbEN4Ijz6XPm8dDhk0jDipztcS9SfZIvLAeWyyE50gw
	7EVtG6LWmYHx6O98EVkDImPHYs8fPETa7odKmh6UvAz9Yl3LeeuKJP+Cp9rGLTIoDUlm9D7U1pl
	weIjWPBasMBc8H/GhzBHQsCrO2IkZnWbt/Lv0fFNmiYAEMfME4yFVnpOD9lBXYRiK9q51WxWXju
	fYJRhsoNEVs1rWlS+BOxENEI4cqUJR7IfK7Kb/uTMfovBB8=
X-Received: by 2002:a17:903:22cf:b0:2f4:308c:65d3 with SMTP id d9443c01a7336-2f47ba082damr22483715ad.44.1796983095431;
        Fri, 11 Dec 2026 01:58:15 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9aed7csm13480635ad.67.2026.12.11.01.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:58:15 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 syzbot+0adf2aef8ca78b84c4df@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH v2] Bluetooth: RFCOMM: release session socket outside lock
In-Reply-To: <179680073266.8224.7607749741757073106@gmail.com>
References: <179680073266.8224.7607749741757073106@gmail.com>
Date: Fri, 11 Dec 2026 17:57:27 +0800
Message-ID: <179698304786.29792.11441353674086531912@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

I saw Sashiko's finding that v2 leaves the failure path in
rfcomm_accept_connection() releasing the accepted socket while
rfcomm_mutex is held. This path predates v2, so this is an incomplete
fix rather than a regression introduced by it. I'll send v3 to handle
this path as well.
