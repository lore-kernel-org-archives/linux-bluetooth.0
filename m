Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833855;
	b=kULp/5qc7Dns8NbVla3KXWHjaUqq69laayMD+MP3XoVL2fJs3SjdJEGJX9bKq+UYHi0D
	 ZhibU86m0rFQPUq5owBHdFG6cLuAAn962R42WZLmE257aHe8O9AR5qy7RIakviBl4TzWE
	 2NrbCzHLKZhoiFYHI+LLbV8KncrgVko3bapb7C1fzRmEZGlikcnb16XBLd9Kv4xWXamTg
	 Vp5IpAU9ao2a03PVZeClc/l8ri+8bTIbmPAUPvtFVWD6O5H/gnmVb+OYYj8hteHEGX/AF
	 Ln3IEwG2WMw6qMmGHX6twuL5W8sZ6JR92dnHA+0Ww3fyzi/EImwdg3HkcVF6l3RAECA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=D0M+6hPQHMU4+SR99+rmHU1q6dtacOzh2hl89kEbRSc=;
	b=hFD3QpobTqaoGiFsZzJ4KmRUAVU/GMpV2haa4P5dlvMRtGPs5dHh0SiHDrVXjT5YbYKL
	 XF0KbGFB/5eNwM11jEA28FBARBu8CMm6Pp67woFP+r7KAggVxqmR6hGal+Li7pNiy48O3
	 zsJmepUxQi73dwK3ABqhVMWXs5g24rQq/5C0T/irO+Fq7ap0MPVEqhfAytMh/yr7cD0h/
	 PNBCDNXCkHM6In52CYt8jERFIFMkaAMLCeWG1auX5YRMyx5Uw/25qhc28PlDJnV1VoKi3
	 kOQq2hwGWwvCv3lfMDRBxVyjqOyhgTmmflgIh6ESB0g5hsZzK17o75XraXAyLr1ZqHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmKfTWBi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA15606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmKfTWBi
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b503e2a87bso11940847b3.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 08:30:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796833854; cv=none;
        d=google.com; s=arc-20260327;
        b=UcwqSc4rQmNhVLFMQVi8svejY6i1tbHvbjeqzQZ8w21UNa7WUePTOHeM1VP6ezFXqR
         TiuhF77oBQjJiWVhZDHlgZ+FXR9hbb552SlN+Kei6Kdl176HdmsSRnV86G2QQ4qM1qLp
         CgkAY59Xe7zsU9GHswqQmGKUHR826g1z1Q67CNJ3SV3gQp7si5QrZa9976e3Dc/ZgubQ
         b30u9mcG/YzC6bBo+hm9GbVgEbPurY5PKvPjbzzwCssBtsyLPINiTwA4jyQ5OPvtlF3n
         NMaAzdTqWb4CCaOAy/Wi8u2ZelcRedNjuld0UZlPhsnVUrbduqZ3hYSmnM4xrOHgO2kN
         N8yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D0M+6hPQHMU4+SR99+rmHU1q6dtacOzh2hl89kEbRSc=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=FCOWw1YCoBYS8EC6ws3kxyhkiWn0P9NlEjX7ee1zBbDe0fsDpoQ8b8e/5eD8sjthke
         oEA5rPohnG5xS+9EwVeHKn2NRrNPSJxUtKky1dqkqsvjOVQvwjd9lAT7RCt0Pe7ILkdx
         63FnJeUYsdjUmdA2MgtITNfbPegRAsC/5GKAkHMp8LzY77osYoX5KWuOFBqYkb91C0W5
         xIKeIOTqnwFqudaq7GDH4QhZ4asPFNBG054riWCuq6HPNrVgD3BY6OYHKuj/AqhGE87/
         yUXZD3Q3V3+CPB0w53erf7+KlejWqu720UV1U+KLpDxumM2zyQndaIQzIoiLofF8JPq7
         sfFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833854; x=1797438654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D0M+6hPQHMU4+SR99+rmHU1q6dtacOzh2hl89kEbRSc=;
        b=zmKfTWBiq4o4glAfip5Pw3lV30WXPbORs+gl6HvebuqvVadCzGEU1MKcqgTlyB++NR
         FWAaBPrtDYkWcaFl+fYzEUZ1AcRkoiQBgQgrszUurX/eBANMkrY09Vzb1wfYAWZ8lUdX
         Y5owvxRMLcxVQSz69SAeeOIK1ttnea8DN35S6ojEbC/bMGVjVmZwQLFMlCzCN9/Cmf38
         3iOinVzQIBR9qI0j6ci0J8jWIPDlwodxdk9PR1eZuVNZcwSMvSgcsHiKh0cqpaLZrtu2
         hLCmw2ybhMcj0lWxZyDP09Zrj0zaT72QDddyUQ0Rk8Hpz9UcQh//ks4FZ139aT1+ftIx
         Ue9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833854; x=1797438654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D0M+6hPQHMU4+SR99+rmHU1q6dtacOzh2hl89kEbRSc=;
        b=ftQ8srxCwwWz/cM2zLZlgqqGUutmKJuHSg8X0mLojIX8iWHiqSXd/ezuWty3A1stmO
         4srJpt9lnC2csGZRsY3y/efJHjW+OqKB2OtT+50IqGaLXljcxlzNUzo3lI9k2TSL2/b2
         fgcaj6EmVeUGckhu6m7H6Fd6oNW/Zs6qbikOfW2GL7vbH1trapKw7LB01/Y53eJkiZut
         H7h66YZI4VPv9JoDtLKUGboD0pNuS1AWHyzs2Zy4bZh2Hqf/CoNSAt4K82/y5tGlLCWp
         nKhWrCj4VW5L6ZSAT05C2CgaB1iCA69JvluoECqOcxa6mzGSkAA/N9pdAicN8wTIe0vq
         vbbw==
X-Gm-Message-State: APuU4Z8JsmzWvkWyfqDmWI5YpUrvPllV6s3dCmUXSIdBTzBm/TWRmajV
	tCP7FN8KCpsImkVwnbYD1MtwysdVP/+Sxsvx4ctOFRYXE93+Y/xMNt6BHt0Gn+7BIm47FZKKl6n
	WhqjOyja1BZmU5b0hquvX7lJw/sMZhbXD+e8mVjk=
X-Gm-Gg: AZFdTZfGPlPOyVJ3ZoQIAT3hK8Kj5rmgwmx6w0VKtQVjmSVfM/GcdugY1ca1AaheGv/
	w/NTONS8iXjyFs6Y+k6g3zVG/t9JGH9zKVhE5sK5K5KIiO6yPYucRuLC23l165p+0yPK/F4A1ol
	JKabr7QF6cUviMqj7/8VRCRoFZAZUJC9T0uFpgdfnIbetamGQpA91hehchzpsKCDAySHuqwq06U
	ZKjao1oywwu8y7g2nMiYw9YpBZPdijH1g6nIhdn48TYbDf1aeTLesZN5CqiP9MiOu3nlWWLxkU2
	WihPQKcovPxOeLqud08uRl0RKTJlMUIeBiSvwuJQwio49zHs6ahxaY6jn1tPNxOBdkRAfRuMWfJ
	AiEYrz/hGbdQlq5b/aS31awy9APlyyuOwoNx4lpkcGzFtYNArDFP2LvOGInR2APvMLXUFf1tLUe
	xqhN1rfEPDVx2o4wcVwHMpvP33Uxp648xlbdxY+OGhm1KXhXoC5Nz9LTNRAaI=
X-Received: by 2002:a05:690c:f15:b0:8b4:cd96:e2ea with SMTP id
 00721157ae682-8b735afbb08mr14888207b3.23.1796833854395; Wed, 09 Dec 2026
 08:30:54 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208132804.1892773-2-simon.mikuda@streamunlimited.com> <6b1878a2.e9ea35b0.1309c0.bcc3@mx.google.com>
In-Reply-To: <6b1878a2.e9ea35b0.1309c0.bcc3@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 9 Dec 2026 11:30:42 -0500
X-Gm-Features: Aa3M54o4WoTlsQ2d9Feo5JPERWmS5YibHSfeD7X1EDAWGVNcqgrzsOc_XcGl6RU
Message-ID: <CABBYNZLznyZBXzawL01BavuXDsV4f+GzJfdF3pmZAvH__UjAfQ@mail.gmail.com>
Subject: Re: Fix GATT over BR/EDR
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Tue, Dec 8, 2026 at 4:42=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1235692/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      4.27 seconds
> GitLint                       PASS      2.80 seconds
> BuildEll                      PASS      17.61 seconds
> BluezMake                     PASS      265.34 seconds
> MakeCheck                     PASS      3.60 seconds
> MakeDistcheck                 PASS      133.39 seconds
> CheckValgrind                 PASS      146.52 seconds
> CheckSmatch                   PASS      245.50 seconds
> bluezmakeextell               PASS      89.62 seconds
> TestFunctional                PASS      1098.94 seconds
> IncrementalBuild              PASS      392.91 seconds
> ScanBuild                     PASS      954.65 seconds
>
>
>
> https://github.com/bluez/bluez/pull/2997
>
> ---
> Regards,
> Linux Bluetooth

Copilot flagged another 2 problems:

https://github.com/bluez/bluez/pull/2997#pullrequestreview-6264368294

--=20
Luiz Augusto von Dentz
