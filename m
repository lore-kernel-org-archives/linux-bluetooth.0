Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798569848;
	b=LIKby7AgjtlFgajjZJBk4bNoVlVqXHgCAnF8Rl7FPxnHtjpjZCTfrecGGmDE2B9Hv/HI
	 zKbGZylyp4YWHig8Pd0bS37Aiy3myQ5Onz8hV+jHqdIZaFbhIqU7emXrt2vxs8V+0uuSr
	 ozN5AFw93TeCsk+yn0QmJqrpqkjaIOyp7DihP3cEnI/P8rghTzLz6qEFHsozZ5nmQ+Qag
	 e1aJIdegHUdNXvGRtO/2RE9yuxocfqXXrk6Ld23GIjTH0fAxouK8as9oWifp3dc8TqI52
	 RJJOi+iam58Djq/EeEvp1mj3qTv0MphY0FB+VRpMulYJ3hL8fRS/fubAbAuvwlpPWzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zaQ3qOGJ6gstvmf7R2FUwUY/+p6sF2TUxRpq3P9bD0I=;
	b=fIBE69tYADma9Nn3sifO3s0tPJII0tPx7+SoA5Y59Fix0vILubitbeJyygFU3rxS6W49
	 /SikJBSDAbQcrDLG1pz3cbXWrLrNB32T0PtT9H6DKIC/dn82Jba4Es47llyKv9b42zFk/
	 dqaBpQQ5BMX1eFvJOufnMDT3rtRooiuqfX2SlcXmzsAM/8PQjXKhUtIjVUGFQRY9Gzmx3
	 6IHR35rPtkiP9RIipMY+zO2HGLWeRabWR4EVJzKVwal4qQkiuUb1nlY/pwS+VfgIkK00H
	 wPXU8YIBXYQHrwkOIYWmPebwd2ak1av8O77gP2XbuUURwsF5YZvxHoRcxoeiW4tw6uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU7UybeK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCDA606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 18:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU7UybeK
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6820c83584cso5500372d50.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:44:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798569847; cv=none;
        d=google.com; s=arc-20260327;
        b=NJxKkFdwe3XGsiTh89nZdPLg6jSLZVsdUQYWhlkNCEa9EYgvKxX3uJxZ8rR5jSWqBK
         zFbwmrO6NT+wzFLiaNHDbgjId3063B7Zb9/gwuJIGxxS2QHtlEe/s8XQshrnTrYm6MPx
         vcWZdD94ytzUpqxh8FED8S3i44FhJi60l8YS1v+F/ONG8dFXOa3JQJQ5aporDkspAiRx
         8wMVVa5pMzO2r6iY/+DKsQY9ke5lSzVDYVc96tTrlLrQqR9jdPKWE5RRmQZYKxvPUloI
         7ACGd5JmhU574bWII/kGeH52yloHvVna6lED2wI5leRAiXKApS61BQI1+uCWS2AhJSdX
         ga8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zaQ3qOGJ6gstvmf7R2FUwUY/+p6sF2TUxRpq3P9bD0I=;
        fh=o/zR+mQSMzJWr18GIo2ccdGtvcPJ6RL/pgE1y25qSOA=;
        b=iUdwGdonel9IHR6AjIaw+oBSZRclcEaN9TmGEoZag7bb/nFhGUKK45P5h0sDales9A
         MHEiJ3bJ7UrQLEPb/dlFUUWa1V6e4+OdTTC3wEhz41Pjh2lGt04lcjD778Loh6X3DU6S
         2zA8XnCDmol1WUIMWsO4hkpE9Fb2oRDhvQPSMKg2ZseSMa/5DlGDyEFhoWqPaMgaZLRx
         6MJdRtKqgGUvCGSoQQy9819fAL3VBSHNPvxI9aur8NSzU5b4k+F8fIHlm16nV5EBH2MC
         Cil9CvJ5xwVUWce/DVx8pPQYjds9awt7JOxLejTt2vq6zTy057gNZmYSc57E4fXRJ1qQ
         Ma2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569847; x=1799174647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaQ3qOGJ6gstvmf7R2FUwUY/+p6sF2TUxRpq3P9bD0I=;
        b=aU7UybeKbx4MdhxDYB1r1eSAR430fd1WyvyDrUGxmUAf3vEtSH8HQGT0W92rE2aW7K
         7G8iRz3F67J+LLvVIqlQDRvlNsKEwZtKPfQms31v6q6ILkr6H5auPh2Sh2mnWYVwGA0W
         dXxrvQ2cyb6nkpJkfzPlK9NF2WDKYljcyustaJu1MEhWKfBbpbqJ5q5btj0k4D/cPjW0
         M+9LS4aNAjjVSqZT0XcyqPDchvPM2i/ZX5bTxPhvmJKmPywq9GB3jkvSiwQcHBvvs8CO
         hi0q1t9uUKrMwFp6f1o63GSQyeFaxD++1jXwAjrKY/WJtjz45qAG1C+5VLqQl29PMh1m
         FIQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569847; x=1799174647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaQ3qOGJ6gstvmf7R2FUwUY/+p6sF2TUxRpq3P9bD0I=;
        b=RSFQvfyGZL7Y/+lXvVWGX9/qwz7SjK/xhXSkxff90YsqZbCGc6pizzbSas5ZpeSLCm
         ED+F5aYkY0dYOelHqYLBvMG8KtMAAWoBND0Q8Keh1px0OuUslfa6p3J5aj6q3rCtXftO
         cMtNOPIKUAGrIap1VhrmyfTJlv1ngNfNyRyEMRp3Rnx2TlJEmxZ5fmo3EXm4vnYNz0uh
         pOZ4b7l3mZ7ztTeVq77eBhmWOK/2XRymvkqHZmDrrirOOQSl+tb2wyr3MLEULODxcg9B
         6Kyev4pz5iAGudAc3zhiKkh9WcnEYrvdyFxIbuulz/DOhMMAbz3FEzJtEyedaeuIMUoJ
         mJKw==
X-Gm-Message-State: AB4q+uHaDUrpDhLfk+4iXSmrz6amy+aynMCHSmlnv6TPbaU3Mypep++G
	kPiTRE6H3nsm8gHloYkNu5IEbqxBwrav+p3MzfQpI3GUk277ASbRIZgKRbe4Vz9U8DncJHey2Ow
	n+wV0bPzvU37TV2oWqWNEOdSZaQdJJ2Pc8+jN
X-Gm-Gg: AZFdTZdjGtiUUYWkp6dwxpY9SljstvVGdP3C/9mzpPiKdpugzIHhY4HTwroVQ4wPVcp
	rHRl8Q9kmIHq4uvehAVIuBSM3+/DBbVqu7or6xNVUZCWYOvMxRKbq/z1uktyfWupBS1e3nbXW5a
	8R2BaFf04CC+WNtwNC24qWBC06dKM9AVOT4xE9q4j1PPvvlaGJh+7G55QsBD1WSOvKzWPP2GUM8
	iPE5UgqAn5dAl3++tT+BFF7xeyjeU9dqql36TZnHDZz9Jd/X62o0p5ZyF5Ya52QafFMVHKusQJQ
	gsBVHieJLD1VLkW8QOtzVDFYKsCk8hegI62qDp2M35A4YbISTiVIKLghNfJxyTWTAPAb+9WHnba
	hNYosA2AW/yf4eCSvvuSRWBRiG2a/YX3iRgRTkbKE5+Y5FNH56bMAGh+myi6QkCBATGGXGb1v8k
	qrK9tDZrb9VCPQEo5FHjK97hfiU/NAcKhr/ScoBapNJx6t/AUr6Hnn24Smd4FWDHmd+LXT4ICyF
	cyjvQ==
X-Received: by 2002:a05:690e:1186:b0:679:9715:a918 with SMTP id
 956f58d0204a3-6820e9981aamr6030566d50.8.1798569847321; Tue, 29 Dec 2026
 10:44:07 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179807584231.3673799.13354916749663154525.bluez-v4-1@txemaleon.com>
 <6b2c8a6d.a282f0e9.2c0afc.7227@mx.google.com>
In-Reply-To: <6b2c8a6d.a282f0e9.2c0afc.7227@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 29 Dec 2026 13:43:55 -0500
X-Gm-Features: Aa3M54pCd3QbpaGY2rwQK1H83uX-W6aKrUEHrWHMb5z3fjYp1KyhAyt4dPFi_Kc
Message-ID: <CABBYNZKfA2HduYWtcjnW_zdpVG2Q0Qnv4bZzk_W+2gMPHgNpvQ@mail.gmail.com>
Subject: Re: Preserve AVRCP across A2DP role changes
To: linux-bluetooth@vger.kernel.org
Cc: soy@txemaleon.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 23, 2026 at 9:59=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1252684/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.52 seconds
> GitLint                       PASS      0.97 seconds
> BuildEll                      PASS      18.05 seconds
> BluezMake                     PASS      272.88 seconds
> MakeCheck                     PASS      3.18 seconds
> MakeDistcheck                 PASS      138.00 seconds
> CheckValgrind                 PASS      146.51 seconds
> CheckSmatch                   PASS      248.07 seconds
> bluezmakeextell               PASS      90.53 seconds
> TestFunctional                PASS      1664.73 seconds
> IncrementalBuild              PASS      279.89 seconds
> ScanBuild                     PASS      972.52 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3096

Copilot flagged a problem with these changes:

https://github.com/bluez/bluez/pull/3096#pullrequestreview-6547410551

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
