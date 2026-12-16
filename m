Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437952;
	b=b1ks29imQFfHgwW8AGlAxB78gQhMtfx33tRIWetGw1+YD/Xgs5zh2nYcu1c8zc8R9V/2
	 dD4k1DCAxtEWEY03ZlDQlA2phc9ZmNshyJJafsT7Uijq9f4d841XN0u5+Zc6u404SqYSc
	 uref39ZMIzc2Xb21iq1mcL45Ebj9nTpbCGcy/Am3zP0OS26Q5FPnAZwI7tZwJjOJaz/Gh
	 siqpwPNfed0XP5Cn1+V8CpV0DHu05sN5QK1n+TTIo3QGJnyQEYqFpC0tn13v47jcQE9tX
	 5f3Gva/9PBNDuyTaRgqOq9uGOXgvqCtxsSeguO8mkmAEqAEVHkKX9nN7l1khrtrbfBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z26NEc06FHofFr4rCINtvdQpzcLYCY7LN8thEFeVt08=;
	b=vVGwY4sN/V4nLPV+xDArmpV8oszZBjXL8x+OLJUnVOhoibmhdiLRuIWGVIcQjh4VjdOl
	 i4rnWFe1IVddYsqtFCofi0rBGgNzdU9hNkdPdPGO7Q2sndm2wc+0h5sltYrrNCHTxSJTv
	 dhf7Uu456fR6ahNDqiaMa3rvL44gXHcezWWT7gKypiCa7neDRyV4ulPHXMlpV61PoZQE9
	 EB3f7+2VOq91BHiNFhfYi5VnLtyCyNL2i/HknppNKyPnywqT2kO3fLwLFnBoIclW1bgEa
	 Eb0CIFt/RQesIYR5+d6yZrlHHiZIvCEUx0bPt06pBGFP5UmJ0PnKArzx5vYvn66szVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muab4HNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2041606A33F
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2041606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muab4HNq
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5e346b658so25308607b3.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 08:19:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437951; cv=none;
        d=google.com; s=arc-20260327;
        b=Vh+YE88PQ30G/Cu3tj72Mj9bmVF6bI9fqy7or/QeOAWI1kUwUo1VDOp1CNHGMmsG++
         rNvyIuq8V2jP+dH0Y52gOk0vf7dWGNSq9AWo+k7UZO/6OD0YBlAPxRXyIZfTd0OAm+Bx
         3Q2nEW9JRCsLMUuDXKDDon50wXWDlfszVDaH7pnCpyKbnRZn9w7SY1YENfD7Ld3uep8s
         ihP5JpwCER+C3gnsEwyAbb2ITVA+/yct2C++Czd7Fmc38115UXQddbpGWbIQHV+NpU5P
         AumTjJQjDu0KIim4+3m77ABiVxC8hZWQRoLTSgy/2sbvJZ4H7I6LQbKBpFuXlbSI6zgr
         HwvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z26NEc06FHofFr4rCINtvdQpzcLYCY7LN8thEFeVt08=;
        fh=kYvjQREqz6bbHleDRD1/Yka3Ud3NJPmqh+hrTXwRKEY=;
        b=N/RH6logP7+FNd6Jsqw0Ffw7qAor838U0CdhOMqvIibUro1KgmrQAArD3ApKqcXkpp
         ECvku8Pe+RGiJ6QhuHCS+IFrA+OrGTO3VIIT8exFlHkTr03KMGQ/FhV2cOScT12q+/Tb
         JidqTVoFGPu3oh2TlS0gE6tiC7PXxNWGmItbe3PWoqTVcs/5PTTEWUHXvyy283EmL2zk
         O86QdlIKcmzX8PbtA4LPYseYBovZ/DfVFCASHdm6IMZOzmVg9UXKUopDaoKVqWfq+wBe
         Ywavtb3FtozWVDNEBrDNRX+dBfE3VZMyb74c0W5e50MVekXWtKuRKmeT04SKwGHnQYKg
         zw7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437951; x=1798042751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z26NEc06FHofFr4rCINtvdQpzcLYCY7LN8thEFeVt08=;
        b=muab4HNqHhsnHur0FOug3jC/KDoRmGEHFssyKkrA/dhYbcg+4u47LBHpNHxUFtKb1S
         YkaBgztz3I7LE4PlMbF2i9QTASyGNaL5gC9L+Kcvh8h9fb2Hts+MYlByfthR3QF5c/2e
         g+h+MTmRl/lt1MeJKP+qQyu8Csr2iFm5HB+3aGY5yTUYed0QTlyYdcedBqxCZYPJVRwu
         U8PN8GfXBaB2dGtox++lTjr3n6z+TxPDK9iblhHlz6oOQqTuMPjrG/AQ8aF29BxvH2sp
         p8N1uv6e66QYwWVQH8f5+9G52tRDILp0HNONS73h1J6zKniFhS4cLgpfjj2iorYCdHwz
         nqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437951; x=1798042751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z26NEc06FHofFr4rCINtvdQpzcLYCY7LN8thEFeVt08=;
        b=a3caYoEP5fB/NVLULJRRyKXT+OxDhT+U5imwrVQKE9cxy64izWOiMshyvtg3JVZQuw
         Hmfs+L9f5/0WEBdvLGe0gbo0A6SSbKM9O44g6bvQotlIPhnhbyamhaUtoBlg8LBd6AVN
         Lu5oyAHyPsKdlVLsAGv2soTMTB6dVJwEXmfAbLDl8bktmzO/pAbUk237kAfvkDAFCVYi
         g3oDD0TCYgNHYHhdpUwrlx8Cq/qiYmeNcE7lXYPl5qOLuIs0L3+ljt/Rzc6173AgUBhm
         AWBIqFfX/pDSbhSgVXSbki7CSSr2JU/1hIFfBl3Yywpy2bxCFAdy+I2JOFub8HWh45xK
         kbAg==
X-Gm-Message-State: AB4q+uGDFXyT1qfrV15fXktshx8UzQCnf5tEdyMuXjlH9LdTnDX6JHHo
	zmj4ZJjk/J5ilmZF+nZp9auWD8jViI0aCOt7vFayDxoLMOSKXukknk6rSCVefQa0cgYB5G+luND
	4kphGeQvwuq0L5KcYgu50SPWKZmgrMAM=
X-Gm-Gg: AZFdTZc7SQBvHS6+RVBRShYtSoDJNhDSgtleJRYItfOpiRrQ63pKHSgzv/CB6eJ4wFD
	XYSuvrIT/gc8yFcJf9BBH5D0CvvvY+wQw1Q8mucX53po2jL/vQ0PC3yAJ6MD3C4DdkC0gN3e6m3
	GRky+OuTfxLKHOsFsNJThA/TMaGCy947+hf2H638YI1WXVx0gL1HvLioL/vdoxKF/Oy3T+sb9LH
	93I0KuvKEoZ87AuPxBHKZRRz9TOZpy3JsVsYnrshVF9EYxdoQx2/IIJEZAxNV2PbCKjoLy4uqdR
	HPjq+UXgo+4nMNnleX1RZWEYz1oZuHiSUwl4kdLlbpvWKWyeAj/1jS1b94kCCjHv5azzvVbFFWy
	6f1TaOKKfuuZIM81zLu+ZI9ZtHbK/iLS9Q4pTMtnnmOhJzdOocwqvzd8lDIhMdNAcUZX48/+9i+
	dgMV2neAU0k0oMLSv5onrPlZaMEwkJqbdihBWjhbqqcOWoxZb7v3L23CmjCiaw+fvG98An+TC0q
	QduJr6q
X-Received: by 2002:a05:690e:418b:b0:677:dae6:51d4 with SMTP id
 956f58d0204a3-680a4580b21mr1097106d50.106.1797437950790; Wed, 16 Dec 2026
 08:19:10 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216103857.52989-1-dfrancio@gmail.com>
In-Reply-To: <20261216103857.52989-1-dfrancio@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 16 Dec 2026 11:18:58 -0500
X-Gm-Features: Aa3M54rtX6Mdu-auPXMabXVkoj6tuMMSsdqb8ZP8jB4ir7mtoKwIvsFptBYLka4
Message-ID: <CABBYNZJ5g0oNjW0_c3dh8OwEJy5GRCHrHTfB1tccx-nU0zv7pQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Bluetooth: Disable LL Privacy on Intel JfP (8087:0aaa)
To: Diego Francio <dfrancio@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Diego,

On Wed, Dec 16, 2026 at 5:39=E2=80=AFAM Diego Francio <dfrancio@gmail.com> =
wrote:
>
> Since LL Privacy became always-on in v6.14, the Intel 9460/9462/9560
> (JfP, USB 8087:0aaa) firmware crashes with "Hardware error 0x0c" every
> few minutes when BLE HID devices are paired, dropping every connection.
>
> Patch 1 adds HCI_QUIRK_BROKEN_LL_PRIVACY, which makes ll_privacy_capable(=
)
> return false. Patch 2 sets it for 8087:0aaa. Other controllers are not
> affected.
>
> Changes since v1:
> - Rebased on current bluetooth-next. BTUSB_BROKEN_LL_PRIVACY moves from
>   BIT(29) to BIT(31), since BIT(29) is now BTUSB_BROKEN_HCI_TU_SIZE.
> - Reworded the hci.h comment to cover controllers whose firmware crashes,
>   or does not resolve addresses, once the resolving list is programmed,
>   as suggested by Vincent Larkin.
> - Added Cc: stable to patch 1.
>
> Tested on 7.0.x with the quirk set for 8087:0aaa: no Hardware Error for
> more than 3 hours with keyboard and mouse connected.
> Diego Francio (2):
>   Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
>   Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)
>
>  drivers/bluetooth/btusb_main.c   | 7 ++++++-
>  include/net/bluetooth/hci.h      | 8 ++++++++
>  include/net/bluetooth/hci_core.h | 3 ++-
>  3 files changed, 16 insertions(+), 2 deletions(-)
>
> --
> 2.53.0

Sashiko flagged 2 problems:

https://sashiko.dev/#/patchset/20261216103857.52989-1-dfrancio%40gmail.com

--=20
Luiz Augusto von Dentz
