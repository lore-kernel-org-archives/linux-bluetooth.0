Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321787;
	b=D4ezAM9aX34OOj2fCHvwSsooJuM4K3U1848IS0tW111QCs7aHZt4FPDROfSaGLj7elL0
	 c4+Tu7sGqMpPulvjVXA0Jcwo9UxExMCYdt1KrhbjFytRjMI45jxoy7uiA2RpOcTO29OfN
	 EreyjcWyRjnFnAbOxvo1RNML63ZwHNuE9dZQb+vbq9Wux+kZRwBHoUMlvcxTk9YW7GFzW
	 ubLP9VR6/hC0QEzpz3CMwCKPXYa2rhCSWovKm2akSwoWGGVKIBOYjGRoUKpD6pbJRorfH
	 ayyJy2YvY72KxvTM+gq++BsDjuB9weu3NTqEKC2Kkuezg0WpVmCT1ezOsXviPg93Bwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3HX1sDglWmN+/7+JQEMGKql0hid3AG5KVktKOvRxr3o=;
	b=zznoGK2MPLf9U6lw1KlTGnNPeTansG/vmpGDcQ4hlhB6UObCL0J/D7zjwjXZ6Tg896xv
	 7honl0QomMX8/6BVTZq9wT9Z2Q8ramAyqMJJfwgOJIw4YPcFxU8A1aGGzNQRdKT27yTl5
	 4a7bQD3Q6RArNCkBjjXfdBUupLvHRh72bgQQuEt7Rpzcd3PrcZIFCVMu889UIea0Z8OXN
	 9Kk0DWPNXdPBrIgMUFZgp09Hs2V6NDRc7yt/aj2724WpMwdDWKIqrIs02zPC/JiU8pgKG
	 O/pYcdG/sQqVs3mkbY6dDJdTbcVFnWhuP0RVJvzo91o4/XldBNoHIjlpaFZ9PgP5gjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="V/bE8WlF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F241606A332
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F241606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=V/bE8WlF
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so58154c88.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:16:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321786; cv=none;
        d=google.com; s=arc-20260327;
        b=QCNhJgZsy/1ulc2IbS34ey2s9W7YDGQ0d42+K7bruB3ko+CUkarlJesaoXk0gBVl8j
         fb66g0mnFFa7gIBP71+nHKQ3EGspdxrSLG2bnhmtZQG5twEPaKJht0AFdLbB00aRxxrR
         S8ObPqkYEHB5efSfXHbxZdGDYvQ0BfRpxnaaCzqTdV21NkAhGDDjXiae/G+ayqs3iETa
         8QBiDeMV1FSCnzWTxXIW4oxPmrSXJ7g4oYohdZFTP53kuRsx79r0FzFhDsVyXeBd3Aco
         +TJuveyQDSYEDn57VXXPqaaRG7xYxQWBfgtpKlBXIeRMaIEZKVpTmfBkZbzLKxrlEYow
         sc9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3HX1sDglWmN+/7+JQEMGKql0hid3AG5KVktKOvRxr3o=;
        fh=v4Z3N2Htbr8NtGqMLkQjkIE/EbeUcf6lhEWEAm07n3g=;
        b=XzrTp9pug3fDBmepLJ7yNrbgw39oWTu+QPC2HPYERHbhShcIRDlSX+mxf+oObv9vEL
         PFUYMg/01uat9kptc5w4IKEymbZl+0wlIMsxj4Gs+sN9bYAmulAWw6o4PeCxUMhEibPX
         FVHIJJsEgRtWx83kb/un4Nd7oNjCeb92uyeSzgf2S6EVJnWNVlZk3fDdyUeTifUIXTFR
         LNriPfFZXdHze8sY8+oqbllgyIjT83LILfxofnQyEV4hRO/DL9jJa+vozeoTZx8aQD6z
         +SxaaC8fLRM9itnMV3SWUMkPIrhPYWuCr/Ex1Raps7haqfPiCNZczEEcpGxUBmH0P2iB
         e4wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796321786; x=1796926586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3HX1sDglWmN+/7+JQEMGKql0hid3AG5KVktKOvRxr3o=;
        b=V/bE8WlF9AklpokHDDkQsfD921vjmMgWf5tFfWyWc1W2lZYEIHSsuAbaNg+P5QwUyS
         uViv3dxd0Wmmur7EWhkoIphDrtgC4H1JZYvrugHPbfuWfKvNLURsVqrNz6Q4bkL8fCzA
         9Afzgx911rocrAPpHAyo+9T+Cj1P7JsB7BIUxFzSY8QlUVJ4aNjlYwU4zqrULclTNRY9
         YM18wnQvHui0a8f7qZVTDFgZEiGDV0AJsD1ayRd2aDyhlotN+ygIBWuHbgYuJ5Pw7ZCv
         vHM9YYIGtV0AMFxo1JY+JixzqyWxJ3N3UU0xrNvHV0M+Ch9XeOpxgT6+aP8N41ep/bG5
         FNOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321786; x=1796926586;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3HX1sDglWmN+/7+JQEMGKql0hid3AG5KVktKOvRxr3o=;
        b=dkDHZSWZBQFR1enU2HyFqmDCkBwDhLXWGmOLsljkdUKj2NRRmnBsuto0SF1wNqD0/y
         2FY51/LR59KHS48LwK0r0CC5224b3ZZzJYZuODu4FA+wJ+N2AYmHyJ3D/PiP2o/ZPf3p
         4vj69R4fkrrcThVEMc0xC3Te5BP2jToNa0278Z3MDIrm4F98yddoMFYqMNH7mKu+p9TW
         XaBox+7CytFqx8BZ+xHCslaoTWJ1MNYmDJUO8PzjUzw+nNpxDJwQlTsfzkOq6tdferGO
         AhZNwIjK5cVPKV8TQpi3tMBPlzAeIC766ot2ZGwGyn8DUbCItzmD21UpWIsYMANtrhx5
         wToA==
X-Gm-Message-State: APuU4Z8sYzt4uCviHNAV2RnHPhh3tNj2b98VgJUrVnxhSVaFGn/jeV37
	6OLfdoTV7Mzfvx/Aa/45JsjkbQEOgCPS+MYt+CsHhHrlKQzRGH+oRPmlQNHTcqWEm2kEiw8gAJf
	zMOjWkabXQPfw7wSMBtSpLIz9YdTZ01o=
X-Gm-Gg: AZFdTZfkYEdjeBVT/gj7GmdJSnSAGKihGJZ/+Sx9SI/Su3wMLAyc5ghuBOWh3rx5w1Q
	F2BZefst0zxRmbx8NsSDukKf8uPATNnHLEnM41zLLSBVVMZOcSm5XHgNHVrJgfg3QV/NURxxiie
	JiDBqyMySPPjZwWB48KDE83+d0W2eaEU7hQrm4TQ7N+/cj5QurjXQ/vOdstLIGWTpj7UiB2ww4i
	im5TjynmneYVWAKnGTHRwzZIqD68zUe46VBbSMBStLwRzXszTTJZoz8ZI5S7yM0dHWYg4fkcbyh
	KzUUqiydgTiROncU+NO+MRH6FnCZ5JYM6g7Cir7MSdU1QZYMrNz6YATo9DsslvYEsV0wIQVYcAj
	aazUhvwtl1aD+9Lh6rDvdCbGcXxGn/qaoWlnLnhvE4JLV3q2SA/5NvS5UPwoI
X-Received: by 2002:a05:7022:1587:b0:1b5:a243:198a with SMTP id
 a92af1059eb24-1b5a24319bamr22540354c88.18.1796321785920; Thu, 03 Dec 2026
 10:16:25 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130204556.357834-2-seb.witt@googlemail.com>
 <6b0e0eb1.77c88264.209d21.cb11@mx.google.com> <CABBYNZKGQiYi4dt2hp03yr4xp-HWBOWnxW0en8zpH9eYeLDtVA@mail.gmail.com>
In-Reply-To: <CABBYNZKGQiYi4dt2hp03yr4xp-HWBOWnxW0en8zpH9eYeLDtVA@mail.gmail.com>
From: Sebastian Witt <seb.witt@googlemail.com>
Date: Thu, 3 Dec 2026 19:16:13 +0100
X-Gm-Features: Aa3M54qQActARn3pLmQDbitLVTkewXGFy4nRYNANQQUfrSN4HarfC6c67TqiyuU
Message-ID: <CADnNn4teoHt0ZUzMi8SHu8C8ERGua5pnN64r55Do8ezT_3Mdrg@mail.gmail.com>
Subject: Re: Accept HoG Report Map longer than 512 octets
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luiz,

submitted v3: https://github.com/bluez/bluez/pull/2972

Best regards,
Sebastian

On Wed, Dec 2, 2026 at 5:13=E2=80=AFPM Luiz Augusto von Dentz
<luiz.dentz@gmail.com> wrote:
>
> Hi Sebastian,
>
> On Mon, Nov 30, 2026 at 7:03=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
> >
> > This is automated email and please do not reply to this email!
> >
> > Dear submitter,
> >
> > Thank you for submitting the patches to the linux bluetooth mailing lis=
t.
> > This is a CI test results with your patch series:
> > PW Link:https://patchwork.kernel.org/series/1227285/
> >
> > ---Test result---
> >
> > Test Summary:
> > CheckPatch                    FAIL      1.38 seconds
> > GitLint                       PASS      0.86 seconds
> > BuildEll                      PASS      20.77 seconds
> > BluezMake                     PASS      319.60 seconds
> > MakeCheck                     PASS      1.07 seconds
> > MakeDistcheck                 PASS      150.87 seconds
> > CheckValgrind                 PASS      165.54 seconds
> > CheckSmatch                   WARNING   316.48 seconds
> > bluezmakeextell               PASS      100.56 seconds
> > TestFunctional                PASS      1240.37 seconds
> > IncrementalBuild              PASS      362.10 seconds
> > ScanBuild                     PASS      1209.33 seconds
> >
> > Details
> > ##############################
> > Test: CheckPatch - FAIL
> > Desc: Run checkpatch.pl script
> > Output:
> > [v2,1/4] shared/gatt-client: Add bt_gatt_client_read_long_value_max_len
> > WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> > #130:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> > #130:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > /home/runner/work/bluez/bluez/src/patch/15039102.patch total: 0 errors,=
 2 warnings, 90 lines checked
> >
> > NOTE: For some of the reported defects, checkpatch may be able to
> >       mechanically convert to the typical style using --fix or --fix-in=
place.
> >
> > /home/runner/work/bluez/bluez/src/patch/15039102.patch has style proble=
ms, please review.
> >
> > NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT =
FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STR=
ING SSCANF_TO_KSTRTO
> >
> > NOTE: If any of the errors are false positives, please report
> >       them to the maintainer, see CHECKPATCH in MAINTAINERS.
> >
> >
> > [v2,2/4] main.conf: Add LongReportMap option to [Input]
> > WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> > #127:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> > #127:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > WARNING:STATIC_CONST_CHAR_ARRAY: static const char * array should proba=
bly be static const char * const
> > #165: FILE: src/main.c:188:
> > +static const char *input_options[] =3D {
> >
> > /home/runner/work/bluez/bluez/src/patch/15039103.patch total: 0 errors,=
 3 warnings, 80 lines checked
> >
> > NOTE: For some of the reported defects, checkpatch may be able to
> >       mechanically convert to the typical style using --fix or --fix-in=
place.
> >
> > /home/runner/work/bluez/bluez/src/patch/15039103.patch has style proble=
ms, please review.
> >
> > NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT =
FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STR=
ING SSCANF_TO_KSTRTO
> >
> > NOTE: If any of the errors are false positives, please report
> >       them to the maintainer, see CHECKPATCH in MAINTAINERS.
> >
> >
> > [v2,3/4] shared/hog: Add bt_hog_set_long_report_map
> > WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> > #125:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> > #125:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > /home/runner/work/bluez/bluez/src/patch/15039104.patch total: 0 errors,=
 2 warnings, 105 lines checked
> >
> > NOTE: For some of the reported defects, checkpatch may be able to
> >       mechanically convert to the typical style using --fix or --fix-in=
place.
> >
> > /home/runner/work/bluez/bluez/src/patch/15039104.patch has style proble=
ms, please review.
> >
> > NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT =
FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STR=
ING SSCANF_TO_KSTRTO
> >
> > NOTE: If any of the errors are false positives, please report
> >       them to the maintainer, see CHECKPATCH in MAINTAINERS.
> >
> >
> > [v2,4/4] input/hog: Accept Report Map longer than 512 octets
> > WARNING:COMMIT_LOG_USE_LINK: Unknown link reference 'Fixes:', use 'Link=
:' or 'Closes:' instead
> > #144:
> > Fixes: https://github.com/bluez/bluez/issues/2814
> >
> > WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> > #145:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> > #145:
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> >
> > /home/runner/work/bluez/bluez/src/patch/15039105.patch total: 0 errors,=
 3 warnings, 20 lines checked
> >
> > NOTE: For some of the reported defects, checkpatch may be able to
> >       mechanically convert to the typical style using --fix or --fix-in=
place.
> >
> > /home/runner/work/bluez/bluez/src/patch/15039105.patch has style proble=
ms, please review.
> >
> > NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT =
FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STR=
ING SSCANF_TO_KSTRTO
> >
> > NOTE: If any of the errors are false positives, please report
> >       them to the maintainer, see CHECKPATCH in MAINTAINERS.
> >
> >
> > ##############################
> > Test: CheckSmatch - WARNING
> > Desc: Run smatch tool with source
> > Output:
> > src/main.c: note: in included file (through src/device.h):
> >
> >
> > https://github.com/bluez/bluez/pull/2952
>
> Copilot flagged a couple of problems:
>
> https://github.com/bluez/bluez/pull/2952#pullrequestreview-6134624147
>
> > ---
> > Regards,
> > Linux Bluetooth
> >
>
>
> --
> Luiz Augusto von Dentz
