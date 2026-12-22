Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951577;
	b=YvAt2SJUky99SSx/Ftph5hGQIdQI75jhpl+bPbP/QPXsEKIwL/NTDLgeWY4goshLgpA1
	 cemAVfzVjtwJf/PUBrINqmHd15BjcMiy0Ghzyr7Y8Fe1JZwDAnYI+AoCIilUqPLoxHaez
	 BncHfnofnEstHV8M3E/FlshcA+O3Sn7fHPJOR7djkild19HDJA7eD+qLL0zdxRRqAW3HN
	 YyZntH/T/0IptCx+rPky7fmkflk/QrmKvqjzpQXMBU2XoculiNUhtRAAvpXpdbt2DoZq6
	 9qpsUFY8AwGRtugqbIh2TSk0Z2jRUJNrYSxNh6h5eI+iW6GvAmaiYx7jWoBJbqCA8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qTkS1aT+M3ucI8L3Om1eobT+3XLsKupvr6EJS++MZDk=;
	b=im4T+E1eYXpQd75aVXRRc+PtpjV25Hfnah9dTlnE7+b/f/GsXjC6rJDKgTbtguCyU+eE
	 qjWiV8xFT1G0fjPG/6zVFx7a0VXAfUbkKIkvsjYynWy4fGnya5vQ0jQ+2IBzx42ZlUhdf
	 NHbCyyKT6nAM4fCVEIo4I2UEnqcqXSpNfXzfP9G1W0AG8Y0VSVtoAb6QIUHVUDqG1V8uU
	 WJMjeelKO7lDYNjaaFmBwn7PoqP1Ft73JXI0vf08xtk/OJ/OgUJD6uuBA4R/9WTmOkdXf
	 tRI8DCaVqIUHuC8Vhglq3g1R4LqdBOYfBhwUBa6It4GKYbR2nxdvKwNEbsKeqdBfCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prg6ENrG;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323DD606A333
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prg6ENrG
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so572781a12.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951576; x=1798556376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTkS1aT+M3ucI8L3Om1eobT+3XLsKupvr6EJS++MZDk=;
        b=prg6ENrGAp+6sWsp9+ziGGMfTr61szhtj9U0FNUdgPeW14oRAmN7Re6+h1fC27DF6I
         dxHUkzeejsRBvsjw+kp03lHU40JRaa1WYq/RsgyYOvFEOK/B1GqU5pwi+W+xyWmDeylM
         Xyy4PETVQ2XVjwgAthxUX2mqVAzKDCUDiDq8UmVwM8Z3UHmjf7mBq5g691X2e6gZef0z
         g/xKqOFp1um6zKuK7gJeX2s7V6zOlo/wz72s4LtDyQkW2/mig/uLvtFld/cbSw29czFn
         YNOj1nqaE90K2VUcmAMbLULSIA+8aS2Lew57LETHPGLVyYnOGhsb/TgoMEkti3I6P9Ic
         +Wdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951576; x=1798556376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTkS1aT+M3ucI8L3Om1eobT+3XLsKupvr6EJS++MZDk=;
        b=UljbEOW4QKTpoo620Qrmx8RntVN2m2FFItf7k30MlAGz5JkGLPw5rlBYf7s6SZZJCT
         mw2HCnf/ymmvEi2bvlaU/h0FpiW3n9NlsrYVr9YIOmCJ+hWTZMJkEEd9hUJq8p9NV/kw
         YQ0wKX/9Sx1o1DasvbyrhuswbF6Nf6pW7XgEJ7jEyeFeGyL686lTDcyT8jtgCs7h5d0a
         qOl8iOJMtw1g8mcsDeQps1zoQ5fIyzKZnMoBnrp+oSDSpTR6N8abP9Fk5I+wwT/gRwWz
         djEFYzUVE7IVIoWFZJxm+GZPwDnTE/cmHeulr1EsjVSsANMx50+udh7WO25/2QQCsvQm
         yAZg==
X-Gm-Message-State: AB4q+uGAlrKxdVN86ouREigejIMit7tyvMjh3gmtqGYTj6ysnQlbmP1E
	mnX/5XllIztlea7ENuVJRc704XR5fxbRdqcvYXfJHLXqjqWuSYKXulyG
X-Gm-Gg: AZFdTZdOfQIcWk8TGsCis5yi2QzYK4RweNHeBLM6/YNWotVy0kHJPfWodpN+f1X703j
	3ohJ1dWLJ2MB19KVpqHEw4KQYtP5su4ktWfbIL/7Q0WchreXWExrvjCpTokigm9wjYg+fuBH2Hp
	JbL/f/waw7TEuYl0/kvMQ2Tcv2vCVQUe0ZXWAShmudMNlMcGxtm8q1nvRe+tXqxKvn6eqH3f96s
	Vwg6D1/D2NHZZ8MLa5Hw2LD9RUshQsFU4bYNy5dVLz23J9ANYhdKYU47vWApx+z4tdkJlIlnp0J
	Cqv+oHqzu5bj4XrXYWdFmbKRA9C8rsQL7JydY07mBtUOBfIIvh0jz3U4BEZ3EJqqTFEcas7K9a4
	4B8rovG7bgedJYg1zm2p1ijgSA/VaEwrbmfi+HvpOs0vlERKyOXlpta5DgmBCJyEzQmzj+QGsF2
	ITU1eUm4TZXOL4STUQTooNNHYrDplr/Pk810NYW8b0/v66X2vSkmYG5qKQsxKSzLiLq8c546tYn
	twaqf9ems8kM+oBMCW3+y4AueCbGTjv60NPuL0iqq5xoJrZ0CnDzIJs6gGWgVG/St1AWKwcjRm/
	wzq1BN17ew47HW4ZzUQRdAOwE45VhRt9NfBNX6IhrEw8ZpafPFaf2m4/KHOwtP13Ygkbo5wqxtJ
	AytMnMQ4PZtUt+Q==
X-Received: by 2002:a05:6a21:2c03:b0:3e0:dc12:8908 with SMTP id adf61e73a8af0-430de2ed222mr2044116637.81.1797951576378;
        Tue, 22 Dec 2026 06:59:36 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.89.51])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm9019721a12.6.2026.12.22.06.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:59:36 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>
Subject: Re: [PATCH bluetooth-next v6] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Tue, 22 Dec 2026 20:29:31 +0530
Message-ID: <20261222145931.9386-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213210926.10751-1-shindeswapnil028@gmail.com>
References: <20261213210926.10751-1-shindeswapnil028@gmail.com>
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

Hi Luiz,

Gentle ping on v6 of this patch, which addresses the Sashiko review points
(scoping the shutdown quirk to 0x0bda:0xb009, keeping runtime autosuspend
disabled across probe, serializing hdev->shutdown() under hci_req_sync_lock(),
and canceling pending work/urbs).

It has been hardware-verified on RTL8723DE across Linux 6.12 LTS and 7.3
kernels (tested on Arch/Omarchy, Debian 13, Fedora 45, Linux Mint 22.3,
and Zorin OS 18.2). Please let me know if any further changes are needed.

Best regards,
Swapnil
