Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798466992;
	b=01VC2IQ+QS8PsKeMRycYhHhiqICC27JZiyaF0y3uh4q9uo9yOfq0omPfJgX+QvyhLeid
	 9zvmxA1/qemfnUkjfbsOSFKjbkwM18U5KSI8h24THDd61KgO6m8O8YtIT1JxS2MTN5rfg
	 z0vfLfQ9xNvvdE5WNIh/IZFkr2cBg/XL96Oui2b+9jXesbA+m/gVO2O5emvkxnvN6HVIm
	 Po55gHrZw+xvPpSibMgJq3C8lLBmX+wV//G0oelRd4iBBAp9awoZszwejR/xD+JxDrG8C
	 GXsauO+3EwOizhgpN5DUUN9pDPiy97ywuJmqxajKPTUBH0VLU5V3bwYLsqvCdc71Mzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ltUW/ArLudXet5yHNr8C0YY0YXZ23Cr35pOBY9HLgJU=;
	b=wuM6pv9nHVWO0wiMqeJRj3uc0si7koq8+iWc/t6US/AZ3W1fzfIkKWemeEsOkLcZjDlu
	 KoQai478M8uHNedNgzVatRcgBS+Q7hx7DolWbq/FFWzk1C3UZ8VCTY8U+PdeZ9j9xCQbU
	 ITdJEdqeL3FYktmIdSnAGTeyYcTUNEATyHzFgZv/cVy+6ejjpBjRmlJOIloWhkAeUfFSW
	 z1+tA30Cqth+74239WDdMKafZXc6kZ4MYdd3/cYHB/kCC8S9YWuEim00P9cvWdD3Wxqh2
	 zZHumvjkJXT/AnasSEUylVkSiFassSi2rfEeKeZngy+8FyzejoSJ+aEhR2QFPmO0N6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMxp2FDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188C6606A682
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 14:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 188C6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMxp2FDi
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c599ff007dbso71592766b.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 06:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798466990; cv=none;
        d=google.com; s=arc-20260327;
        b=S4uWViHO99qGj4q7dEyprL1Q1PQNRZE8QLWqT/pjWehSc0RkW6mgKp5qyGHvZUjePE
         r5bNdvBXJWlDu+SGtNuOvyRNVht3sxGnfk/uE/8QppdNTn1CEZv/Gcu7KLkKNtUe2iBD
         7xN8HJ3O0axpPDfvck/4DOOV+sAhfv/P+Fppbp++FbxIJeYcPC3NFw7vAjDh9arzxvKE
         MoYYfads7odfaaRavtPuKYbIPzhV56+6sdDKz/7cQzs5c3/oRnH+1Fwi8AWl5ePt5Bzq
         UitRmxMjtiSYVDSOmC+YzjfUySeugYtL91RN1KiLKnujEQ5ME2a0XSLb1usUGcarzyF+
         +gpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ltUW/ArLudXet5yHNr8C0YY0YXZ23Cr35pOBY9HLgJU=;
        fh=FMV8uxx5e0fr5+I8KVHlRjjCM3vXPz8jXXPZvWylIIg=;
        b=PgIMy9OU2ic+tg8WqFAZj+tiQp+hIFd/AdKy//N9KGvPIiL8U/0oYoBr4S7Ed0o3ht
         YtH4m1SReefNaYwzMfba8vyn+45ZTUHPtgfFS3eaIewKUCKxtkEpQn0xFiLQCRhX/NXE
         YNnlh1zjJDqARoEyVHJt/Blyg4NuYnvDRXsEafezOft14y3uV+J2DhKWGwG9P3suZKpA
         BOPJcoXaxttkTsMUkaAf/AMedUExYaopDQ4Qq4ZL8SrgdI5HVwCi2nTFoU/k83t8n1sW
         v095OvJci2dlHargI0mb3v6xDiRrF0atkVKt8rtNbJ41bVd/5317ySNB9kdDcwC+7fMK
         jxSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466990; x=1799071790; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ltUW/ArLudXet5yHNr8C0YY0YXZ23Cr35pOBY9HLgJU=;
        b=kMxp2FDi8paUUhzOzEjF6k7UYxGwfT3+TZmx1AISrDsXbPrFyFMuxX4mCoktaUyRKL
         Mw1eJH7dU09D51m9J9Jwx1mHZ3yhwhp/Eq7ncz4D+t1MYgKKziFzA5B/5T1WkJeyesvn
         vnBDW87El18rVsQvOSDzkK0HpMTRSh4WXqFwwuSXBbajPWi7/Lbjuh70vAK+UrLng8BL
         iDPweDnn/zeMclQW6OuVXPkK+SArl+Pt2em9kZ2DO9ubC9Q3Rh9sT321vrHZ772L/I+R
         6zIBcSB1WTNGLLbgpXwrURS3h94Kwxv8b/CNgu3pUrW2TNWq1HqsDvN/ecjjmOEJ8TuY
         Snkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466990; x=1799071790;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ltUW/ArLudXet5yHNr8C0YY0YXZ23Cr35pOBY9HLgJU=;
        b=gPs1zoxW548UbVcmo6q5YZpJLxxuzrqj+MuzAvAob/+jOeZ+LuzQPAfCvM8RH9weEe
         sAX6cVNFFKsDeC1eN17teFBPTQJlhb/LzIIpuE+im9idn1xyqsWW9WvsJP210Lo4fhvR
         qOuuNHyU8NWAIMBsbL0xY9y4C9G/lElpN4XILCyglGzZI83LjAWLxmgvUkWUwe2rcvO6
         58kqGzGd98mJyFhVGSqn3BELke/wRNUP/o89QLiTyixwESbWDqtxYlyCl3nrbnMzzpXB
         6unni3GDxQtgzPIqfcZ43Oun7cfd7mprNYZIvO3W35fwy8UlCwrg0VaZBxDnpwdIXMiF
         rc5g==
X-Forwarded-Encrypted: i=1; AL+hErHy5vpSIBTvbc2E3E4vk2GDDrTCM/9FuvOHeTrRUxkj2rf6fM0ZH3+qYiYJLR/J9OM0ax9e92k6av20jA3xdK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzEQKwawYpnfc9iAXVv/10zi5nYWU9NkNKIn3wiY9im9vFLiQx
	AlpEZ126tENzzi7evJqG9OE3RYYsyDcE0DvWkde01BvLzNoTn3shSa0EKbHU//hSFj9hG58WVJi
	LGeJ7eYMVqFqmGHpddK7UEVk4hYRqVEs=
X-Gm-Gg: AZFdTZcTDQpd00u83ZHDJCIHmYLvPaL5793OtAyAW8GZzeZKyAjHXXvhrEjnaiUSdjx
	zO9ermbTeraTKaNsKkkCvfRU65Cd60GDCIF3qhE+JEeF/D1Jhsaajzq20TVT2pQucTBwezeeQ9x
	0INIf0eaSfFGB7/QSHd0zDYazSYTRwVdLXzgJaP9saziY9WIYWs0IHx3LNjvm2sdek7eqLMbWcX
	eQPOXXJsfP5iVLOXJqPBwzrZbxmjW9WtXsDMy9lAsqSlX0qf+dApMVy+Puw/5BZcE5XSZrVRj8h
	SCF0IKOfbBYT6aRB/olNn38EWYTuSdQHtDPGbdv20a8y+/nDh0qhiuhdhVDyxAjnYkH9DvYs+iN
	NKv6OyovF1FNVoU8SZp6OXagNYxisNeK8wCwyNb/Tq+waDf1i3vQQgMFBLR66RGWSWjGXA0GKXO
	KG6oNVi/RnsgW9Dg==
X-Received: by 2002:a17:906:2747:b0:c56:2fc8:4fd0 with SMTP id
 a640c23a62f3a-c59ea818c9emr1300216266b.4.1798466990046; Mon, 28 Dec 2026
 06:09:50 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227102623.3485585-1-rolandschober1968@gmail.com> <CAMuMMbri6PXwDz2XXQOK+TAb3kKksfH0ri96AWoTNpYiTTb3gQ@mail.gmail.com>
In-Reply-To: <CAMuMMbri6PXwDz2XXQOK+TAb3kKksfH0ri96AWoTNpYiTTb3gQ@mail.gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Mon, 28 Dec 2026 15:09:38 +0100
X-Gm-Features: Aa3M54rlrPgJ6IgUkeMJBP5Gu-W-uJY37b1YI32BnHHUiiQYFgkhi1lNUCpLATc
Message-ID: <CAC3RtN-9Xacxk13S-ZxwJohW4Y1xBSR84ma7+E4BCHYrv2S12g@mail.gmail.com>
Subject: Re: [RFC PATCH v4 0/6] Bluetooth: PA: Periodic advertising sockets
To: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kazem,

I agree. The sync itself is already in the core: hci_pa_create_sync()
with a PA_LINK connection, and HCI_PA_SYNC keeps it to one pending
Create Sync per controller. What is specific to ISO is the user:
iso.c is the only caller, and it is the only one which takes the
established, report and lost events.

A scanner side of the PA socket should use that same path, not a
second one. What is needed is a way to tell which socket owns a sync,
so that its events go to the ISO socket or to the PA socket.

This series is the advertiser side only and does not touch the sync
code. I would do the scanner side as a follow-up once it is applied,
and how the ISO part is split is for the maintainers to say.

Regards,
Roland

Am Mo., 28. Dez. 2026 um 14:15 Uhr schrieb Kazem Firouzmandi
<kazem.firouzmandi@gmail.com>:
>
> Hi Roland,
>
> While working on PAwR responder support on top of your RFC v4, I ran into
> a challenge with the existing ISO synchronization implementation.
>
> Both ISO and PA sockets need to use the same HCI synchronization commands
> and events. Since only one Create Sync procedure can be pending per
> controller, we need to make sure they don't interfere with each other.
>
> Zephyr handles this through a common periodic advertising synchronization
> object used by both LE Audio and PAwR.
>
> I think it would make sense for ISO and PA sockets to share the same
> synchronization code in Linux. What do you think?
>
> I'd also love to hear the Bluetooth maintainers' thoughts on this.
>
> Best regards,
> Kazem
