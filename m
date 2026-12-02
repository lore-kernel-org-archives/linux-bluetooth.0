Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227996;
	b=itzNLfiDpXmuuWJwLDyyWrjYZdrebTu578+zikSL+KcVDNLJ1upxOFoPAB1XGVMeJfns
	 9zX7HHp/tF8RChSvbBpHtEvVxuN6f4e1QYu9+BGCt+zizlpn39bvI5pk+SG7fVm8zhbfD
	 Gg1rBgnJcr75LsD9vNdAE68LtpSZ5IDnfOU7exe0WInoc1sYNbjwIhjCEdUZZse8DZjl9
	 LB9wjFnCh7Sc851rUGBqZgJUqE4JnbvGb51gZB62tlCUTPMr2oS+sovZFovGYI1MPWcGT
	 RWClwjzNks2Brco+nRAw2mVoFXXa9Rc/1X49lXZ0TPbGIEbBxrpwOQSEX5P8t9en0RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Hs18D8y4ZJPBcuM8DD+8W9PTeD2IyaeWigSwP/fe7u4=;
	b=lQJP9K3bOfQRTmTTRlXdEguHgSkky21k9cti7Vcqsz/glbyHq39wtamtB73M/Xu234eR
	 pBKkBAiniBzMgMiZ0fITIaL0Iee09vg/UNpRNVHRaohFCiiErz5K07Ma5AXJ58OTpQjrj
	 iA6bCappKrR+3JW4+fwkEgm/FxKMpvLSnpGzOgiU2XNT/xWwrXeSjvzO948JdzMdxFipn
	 Kktrc+32Kq8IMKC5a/a09p03jX6AVDhjFzJ83lUnFZ+iRU1mULU3TnZj5G0fLGtWr7LTq
	 eEt+lX9LUBSvSm070gr5AtVCgqw3JAKW1RH8ELbF38MCB6ezQNBfVz+i4XoRv60Rl4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltRy6kKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CCB606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 16:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CCB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltRy6kKI
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db5e13b0cso12549350d50.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 08:13:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227995; cv=none;
        d=google.com; s=arc-20260327;
        b=BrrZD0/7gLsYLQGCnXW2eAjbPbhnL2mIBlvM/qLMRYFwVCbtWDZfoRsrvuXO1geFT+
         e7bKRbfwUAryrR1KaZdDGovVNTEzv3V+CaIECgokwArpEdfcZFicW952XILIZyH8GkuW
         n2NPF9ShFFCawD+ww+DcBAArUSCCpETgcwHjiyFsH3GynQqD2W++yn76MwL+B8BanUE6
         LBmqceGSND953szG2ne66RHEzJrHUxv+KQZpTihxGbQs+5VrBn1sKAggt3MVOhLjeXR6
         Ls72zQ3JkDr/dGQuqwczG24+X1SmpfygkoQfKoG9ZRqTTpGGHJDUObWbZrwjTLltFomK
         bTVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hs18D8y4ZJPBcuM8DD+8W9PTeD2IyaeWigSwP/fe7u4=;
        fh=8SOhyrKUrN/H9wDyeXFzGpK23nFEM4xU3D/0iOimIFA=;
        b=nJ3njjTeFJzYzCAoX9olDKnDXa2fshpDpxGjA2Z496ccREJs9Pcj3h2LNBC+MNHAbN
         5gHisxPIvVLRqkI/K6A9pfC7JOpFyfdZuhhdqvqaXPrvtxASN+2n/JEJqf1DD/nDa8C/
         wyb1cw6H1zoBw3adKyEg4QsiXGYzmglL5mztOyLc6AGO97qhVqiNyZJMB5r6sGq24r4y
         6QpHvAcOKvZzZTgWJ+3GNqDcsIDOEmB2YY4XG19RL/KdLS5J8HH0iLCe6Ix43ksTwnz1
         XSEotDKUVtaR7YbSwGMY8N5IlD+DA1631ywmtV+/VXkagNlx7fc5fp3H5G3xYpXmns/j
         l5pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796227995; x=1796832795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hs18D8y4ZJPBcuM8DD+8W9PTeD2IyaeWigSwP/fe7u4=;
        b=ltRy6kKIRUVqkX7N2gC/NLV4AjTmazl8oK24N0QNk+LmsgB4BLkrOSEjElgfXNfl0b
         xmqpIPSXZbLaafkNtu4BVCXdP3fJ0DoYgJFt4qjQ+RR6j3iuUw6P9348iTZc8EzNDw8F
         4OV+Uk/8EGVF6d8wEEAPkLCHnrXBCYKmOAM37/zLd3v81wj221x3UA7XQF7k3DjRV23l
         eRMr54UkQIZcqBgwJWF++cJdMGEDqXxRjre+/fWuqYQXXs1WP2xDxFVhhelkMJ/iqCks
         7/FIONCLSY+yjYzdiX+MrCfJ4yApjNrANDOkVe6dHnc0TueUVHkG7qEx5Jas/LxNsszu
         AzCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227995; x=1796832795;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs18D8y4ZJPBcuM8DD+8W9PTeD2IyaeWigSwP/fe7u4=;
        b=rKwPDk7mYkDWdQ9Tx0HS2qsEeNB/vWc6iMsMA4UVlDkZG8UantN7gjnDBZwgGqNXLa
         looedkkAXVhHTCerJBbt4LeNYM9GDLsrWCL9tEm8V3ZA82YutWEOhyrTxmB1YeYFy1mb
         tOJs4fYLlFFvdllNfpjEowqM7Zh9hYFr7WycBFR2rxklSR3w6AT0+sqCA0qUP/Qep/py
         qyr8/ko8rwYwP+54+KhNeJ7rlHAj54S1F3nH3cLOKSHAzon7V8hlpYMWdYntkqfeSREZ
         BuL0CY2uOZjRQeZJd4AOaqsLRMbwuZet3gKeIBPHOaBlaZYhIyXLYnuXPsM0QtlUrQKi
         EE5g==
X-Gm-Message-State: APuU4Z+fZ9WuNuB8kMoOyD77ogHEQCs85lB6Aqw9oDbVy/ezvWs95A6l
	3Mx6DVTUG9nUtjDl8ad77xqzCIWkVFikCQ1V1tyDbQ4y6+PgEeceyRZsdQpLmbx5W5ilRyKuCi3
	zc1SK9r41DY6ayzvpliYcsxlK9Dnf8BMX2LNTs1k=
X-Gm-Gg: AZFdTZfQ8c9xyRcjMwTDKt0hk3+WMwhfp2ErPFv5kRW6ZXS4AVMuB/Pwmx2RrnvpHi8
	SIB+DQ5trPCm+S2eRLZDbUtrQTizMIPw1BnpjurcLfqZ4jhZnnKAVxbbPYqqBpy7DQrnV/vf4R1
	TyaO5W1y5Xc3zXE/BzlYHp/j3dk1Q4V6KiktXNm9fLwZpoJ6MyV/AzJH86gonyU7gRsOr0rKcYc
	SvyIu1eQZT+cmJujzLaJ6u0y6evL1hrmQE3sgt1RAAw/eUyEPCVhUN4anNu8fi5wE99a27AKEyV
	DHiOnbnLlfRKI47+wDOrXNHwNL6btTSyRcH99Z/r/+M7jBFS9DDxmnn+C/uwe/8FAnH0BJC/uK4
	UcAqVdRkD1D/JWbqtmozGy6HApMXzFbW7yTmiUGRH68WtwbTWUYVehPhynAB+H/Hyv5RboXskQZ
	nC6GIz3M8lfH969LMjts6LFb0ok5y5srePvb91qFXM1Q2mJQJhbk3k96A9
X-Received: by 2002:a05:690e:450d:20b0:67d:b3db:c88e with SMTP id
 956f58d0204a3-67df448c4a0mr10655460d50.61.1796227995414; Wed, 02 Dec 2026
 08:13:15 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130204556.357834-2-seb.witt@googlemail.com> <6b0e0eb1.77c88264.209d21.cb11@mx.google.com>
In-Reply-To: <6b0e0eb1.77c88264.209d21.cb11@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 2 Dec 2026 11:13:04 -0500
X-Gm-Features: Aa3M54rXsxmMCumDH7rtfugyK0T2qv_O0lJs_DcTffAtkPxHXNPoAtvACamxhM0
Message-ID: <CABBYNZKGQiYi4dt2hp03yr4xp-HWBOWnxW0en8zpH9eYeLDtVA@mail.gmail.com>
Subject: Re: Accept HoG Report Map longer than 512 octets
To: linux-bluetooth@vger.kernel.org
Cc: seb.witt@googlemail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sebastian,

On Mon, Nov 30, 2026 at 7:03=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1227285/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    FAIL      1.38 seconds
> GitLint                       PASS      0.86 seconds
> BuildEll                      PASS      20.77 seconds
> BluezMake                     PASS      319.60 seconds
> MakeCheck                     PASS      1.07 seconds
> MakeDistcheck                 PASS      150.87 seconds
> CheckValgrind                 PASS      165.54 seconds
> CheckSmatch                   WARNING   316.48 seconds
> bluezmakeextell               PASS      100.56 seconds
> TestFunctional                PASS      1240.37 seconds
> IncrementalBuild              PASS      362.10 seconds
> ScanBuild                     PASS      1209.33 seconds
>
> Details
> ##############################
> Test: CheckPatch - FAIL
> Desc: Run checkpatch.pl script
> Output:
> [v2,1/4] shared/gatt-client: Add bt_gatt_client_read_long_value_max_len
> WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> #130:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> #130:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> /home/runner/work/bluez/bluez/src/patch/15039102.patch total: 0 errors, 2=
 warnings, 90 lines checked
>
> NOTE: For some of the reported defects, checkpatch may be able to
>       mechanically convert to the typical style using --fix or --fix-inpl=
ace.
>
> /home/runner/work/bluez/bluez/src/patch/15039102.patch has style problems=
, please review.
>
> NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FI=
LE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRIN=
G SSCANF_TO_KSTRTO
>
> NOTE: If any of the errors are false positives, please report
>       them to the maintainer, see CHECKPATCH in MAINTAINERS.
>
>
> [v2,2/4] main.conf: Add LongReportMap option to [Input]
> WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> #127:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> #127:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> WARNING:STATIC_CONST_CHAR_ARRAY: static const char * array should probabl=
y be static const char * const
> #165: FILE: src/main.c:188:
> +static const char *input_options[] =3D {
>
> /home/runner/work/bluez/bluez/src/patch/15039103.patch total: 0 errors, 3=
 warnings, 80 lines checked
>
> NOTE: For some of the reported defects, checkpatch may be able to
>       mechanically convert to the typical style using --fix or --fix-inpl=
ace.
>
> /home/runner/work/bluez/bluez/src/patch/15039103.patch has style problems=
, please review.
>
> NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FI=
LE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRIN=
G SSCANF_TO_KSTRTO
>
> NOTE: If any of the errors are false positives, please report
>       them to the maintainer, see CHECKPATCH in MAINTAINERS.
>
>
> [v2,3/4] shared/hog: Add bt_hog_set_long_report_map
> WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> #125:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> #125:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> /home/runner/work/bluez/bluez/src/patch/15039104.patch total: 0 errors, 2=
 warnings, 105 lines checked
>
> NOTE: For some of the reported defects, checkpatch may be able to
>       mechanically convert to the typical style using --fix or --fix-inpl=
ace.
>
> /home/runner/work/bluez/bluez/src/patch/15039104.patch has style problems=
, please review.
>
> NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FI=
LE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRIN=
G SSCANF_TO_KSTRTO
>
> NOTE: If any of the errors are false positives, please report
>       them to the maintainer, see CHECKPATCH in MAINTAINERS.
>
>
> [v2,4/4] input/hog: Accept Report Map longer than 512 octets
> WARNING:COMMIT_LOG_USE_LINK: Unknown link reference 'Fixes:', use 'Link:'=
 or 'Closes:' instead
> #144:
> Fixes: https://github.com/bluez/bluez/issues/2814
>
> WARNING:BAD_SIGN_OFF: Non-standard signature: Co-Authored-By:
> #145:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> WARNING:BAD_SIGN_OFF: 'Co-authored-by:' is the preferred signature form
> #145:
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
>
> /home/runner/work/bluez/bluez/src/patch/15039105.patch total: 0 errors, 3=
 warnings, 20 lines checked
>
> NOTE: For some of the reported defects, checkpatch may be able to
>       mechanically convert to the typical style using --fix or --fix-inpl=
ace.
>
> /home/runner/work/bluez/bluez/src/patch/15039105.patch has style problems=
, please review.
>
> NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FI=
LE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRIN=
G SSCANF_TO_KSTRTO
>
> NOTE: If any of the errors are false positives, please report
>       them to the maintainer, see CHECKPATCH in MAINTAINERS.
>
>
> ##############################
> Test: CheckSmatch - WARNING
> Desc: Run smatch tool with source
> Output:
> src/main.c: note: in included file (through src/device.h):
>
>
> https://github.com/bluez/bluez/pull/2952

Copilot flagged a couple of problems:

https://github.com/bluez/bluez/pull/2952#pullrequestreview-6134624147

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
