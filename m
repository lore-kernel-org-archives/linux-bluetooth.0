Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258780;
	b=Ci7AZuz/4aaPpq5oqbkINwrHk7eMTyJ2cgyCt9IHylA+TLoj+fyviXA1CT4KNxH4yCj7
	 C7vPp1vswv6nRBzTqVpCLhgqDTUAB+bibrch1W2iIH1G9SaDySD4Sph66/gttMSNH9iDf
	 CPmmMhnk1G0xIYlewJq3LYj0C2GEIKjVjLFiAMTBf+04kcaeupA/FDcEQLgmnDgzAyo9N
	 /zHrPN4AoOqsNSICUnlgeGq/ScLgfU29EXcfWTRZR6+dZze45fQoUZ8SUcgiSMLnIXeDw
	 4NYBPdM20xXHVamd1I59T/HxrSrib8zcK9cVAvPx6C+WpB3M0ggeoVw6VtQlOeq8jtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=AlxIDu8W3UigDkHKVuFHp9yc5hvfSTRCravRGgIxSJY=;
	b=hXH9v4uSOavMa6+YFvPFtBY9DWOZBdu4PoYB/ay4GPjU3sYmnFQBZpBf/GytFcAIBm5L
	 K/tRjt1udQqAFV7zZu1H8KtTvICSKY92loPLZtHr0GrCqJf5LdkTNRW3sMR6Z/qC7rtDt
	 2ESU2Jnpc8xFFCUmtnwIffkshUaCjL5v0EDE3njijUglxeefzq9eCayYBi3ov9IKsdeIY
	 vzXTKvBYUcpCNd/RyyXkR9eeDH0Ww6MUF1wd1ycW6SSRF6OkAJNgI+sDRv19SR7moWyBu
	 nKeACULgHhzqrkaguUdgg4nhO2Y51BFipXmducYoH7pO31a7qKyusKC/cmqc/YihVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrnThv3i;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E924606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 00:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E924606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrnThv3i
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso9499550a91.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 16:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796258779; x=1796863579; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AlxIDu8W3UigDkHKVuFHp9yc5hvfSTRCravRGgIxSJY=;
        b=YrnThv3i3JtzB+UH8s9PiY1loXUULaWsVqWwLm1yCvvgqUbSLgz7e2d8Izcuep77Js
         qQP2SfL/MEqSwOmy8eyd72EnKc8TB5u/jpbdcwFTlEgIRUgxSxAA/EBpt35+JJhEBHWV
         MktWjQZ3riB2i0ld0rqlkbUnSHW9jeCENAJop2ReIS5BwZ7RGn9HWLTcRCbwrfStO4uN
         oKZ7oWkmttLwv6RJnnUfEgFXsNBnqvuD/sBpjGdZFZvljpsnhcdAyZ1apxz+mAW5BPBX
         shxplCJ0szownkdOZlwI0074XP1gR+jQg9WCMzb0AB+8CX+SaOxC4gk6HwSS722VXA6P
         ErhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258779; x=1796863579;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AlxIDu8W3UigDkHKVuFHp9yc5hvfSTRCravRGgIxSJY=;
        b=BavV8ZxpiDNnTI7GkuceQopgWvBWBsRLKJBkJuRgpfmazsy0XMbycnkmBONk3Z5X3u
         JsyxavAaQ34xcWNP8rlv3FhkvIi1RagukDZhTxHYA7nBTyAIiYDPjK5+UTuPd3Xo2AXK
         n2hElW3MhuDKMjpwFeoZekizZkLcLSp4QL2C4OPRduVM4ubVuesHF/PBaFGl2CuFRi6z
         luz6cScXLeiqFzQCayODnls9v9ON0cxS78zDfPLs0VRTv0bTE93ZKB+bc64IG80km/kd
         CsFnReQgSgW2HoeU8pv9OpY0TGtgLqZIfJnLgogz0230ril4fYtppwKnz6E16XEEcvcF
         bmxA==
X-Gm-Message-State: APuU4Z+ZwUh2CnwgELDyOr0kkVGOQ4qvfaFpmg058N73pBZeFjDAcuYV
	MnNYXCAuUzy9q/hhW3LG5SFZ0bM7PnzEfh/fEmplVE+h2m2Q2+llAm7hI8pXAg==
X-Gm-Gg: AZFdTZdjzy/rBVg4CzHTIXyUKLh4oLWzPfGu141UIFIu0pnRgTmOgArbZbMAcOglmq9
	J35ClnfHWu+hVgrVnJCAM42ekvPaouBintTkWAvX8hRzkOgHR83edZaKoBnpfFbmyLW23QU1DVF
	OF2glgvApaHAUu8Prtd6wCnpU9hr9KUzji609C4k+/TTKq6QDQqvE4MrBnEq8V2EUyxrKoRLWZ+
	xmesGuvZbVYggn3eGp/TPMhtIXOYZRSNI/tmg7gNa/5H2p1bc55p1jVXORvI/TxZg73QJVvgXnN
	Uz8jou+kMsvbZDLRjtyLVPrJcDmafxoq97/vQfQVYdHjQSLnSl1KOAanhhCek97jN5TZlzxwwS8
	y3dBpj+Q/OUl4JrZPVWjzs/U3DriqlTHor32/FIxMgq5tBztYGS/ZLHSKpE+vXQENNWrisCe8Ln
	JSet42Q2NuS67v4MIV74mYmBznLn8yqYm+DN8IqpTmIcFuu+oMmEQzB+bzg2X40YWwzmoVt13Dk
	KrRy7fCFC+eilQW/PaozxXKc2UKCcq8mDclAU+xnC6Jj5hUFv8YneJlJgwmVNSgTtKCnBg75TsK
	eKP2DvQ=
X-Received: by 2002:a17:90a:d2cf:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b41c9b9dc1mr44326016a91.61.1796258779344;
        Wed, 02 Dec 2026 16:46:19 -0800 (PST)
Received: from [172.17.0.2] ([20.64.183.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfe9bb9sm21924017a12.12.2026.12.02.16.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:46:18 -0800 (PST)
Message-ID: <6b10bbda.4c32ab49.38baf7.82f3@mx.google.com>
Date: Wed, 02 Dec 2026 16:46:18 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7943189318338032734=="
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
To: linux-bluetooth@vger.kernel.org, wei.deng@oss.qualcomm.com
Subject: RE: Bluetooth: qca: Add QCC2072 support over the M.2 auxiliary driver
In-Reply-To: <20261202-b4-qcc2072-aux-v1-1-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-1-9e43386e5417@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7943189318338032734==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/power/sequencing/pwrseq-pcie-m2.c:242
error: drivers/power/sequencing/pwrseq-pcie-m2.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============7943189318338032734==--
