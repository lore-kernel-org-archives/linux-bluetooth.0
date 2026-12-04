Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796397814;
	b=PhCMNcN7YeL46uGMIdZeCNbG5E7k59dOwyCe6harZaajDWcFSH7JBaM+ZpEbu4m5es4t
	 DqV7/qvl4z5vinQwIEQeDtdaIPfLfbylvGL/stKUVHaGFr6nQ3N8kauWWWlzRKMPyCtL9
	 Pw7zzXtJegRc07ORZTXO+2WRnnvyERhvZVeHi2lK+tEftO6rA7q+eQbO/podg2/xX9uF3
	 h2z1w/v4IoizOXEnDXHN4mbT0fiiuS+fHpZxrSqQbeOLf3iJ8z4jf3eGcPkjOJGf9qywf
	 OJZPL1SFwt0IYlIA0Ob9deHeZvOAftsLsfhJz0oiG3hIvbQsGWtiIF/pY+n4PBN5/Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xcz+xjpPf5Nt61O8taS3uDyw+tU5iNX69eekYxoJj6E=;
	b=pzky7tJDEyZBHpvzO/uKvFl0lAZHYckRYYAuIa/iKiIcbMbzeuXNR+uPlAFco0DZRLoN
	 JL0oJ5ohRg88medyPjSlr0KH4Cnli6+IRwfTLg0Vrjs2xl29rPWE+r0rUZoz3wXLOVx3G
	 VsCl9C3fqvK9eASW6OEq50vZVXxQkg/XPIlHLGLuyTZLaPPgbeW7npiyovVlauumHqt9g
	 83jfUf+o9xo0ks1M293JeeUOUNNbw3p4TWEaPL8zQPVLDVv2zIHsRk6xr6lZZ9B4xuE2U
	 revOqgj2oxLc+BgM1C7cTd224sjUuxAi5fnj7BAPWrV38qKK8Nxohcc7Tlnj8Ij4G5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlwgOyn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F404606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F404606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlwgOyn1
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da62357acso1240358d50.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 07:23:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796397813; cv=none;
        d=google.com; s=arc-20260327;
        b=pfwcR0Izetwr1vc8rBVsmbnZK0m9VArDQwbXDvGb31xncIRTevbr+Pl7Kbiyn/jBqN
         sOI9/ynLu17DvRfPpoUSyjLYl1+Dp1KI0qSmfQgh9mRlI0zkgcrIhHRsBsIgCpkun0BE
         izen4onQ87DWKmdApFTogEz++/2hj5M25aLrKxPJXZ4Ams69nVsJ31u3nJX4aWd1WiGC
         +2yqAZDzky0ByaO88TJY9aIeJpOiPi79RV/HUIU3KMqHNjDra5f26wPoCNkrdJX8WdxK
         tSjfTf9c9JQ+ZJVatGjz+OziM+LkrXAkUJ5Ot6VOceXj3bM4Jenaqe/38jLcWsvCTmva
         5T+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xcz+xjpPf5Nt61O8taS3uDyw+tU5iNX69eekYxoJj6E=;
        fh=vIx0i739ZTR5XYuHCJoPRyUUyhS/CGB3cVdSCh8oQ+E=;
        b=JotIqzp+EmTTh1qojhu1LmvT6ICrTovVtZNshuR6PNVRnn1s3YN9PMVjlSsOLACn8x
         f0YrTq/xe/jc6gS0vOAzDdlMB9lybDyEjcNSfzRt3Fp96PVAWMd40kUarVs83MN328oj
         A8raGY+t4Hf9F8xuAjgQL6pbl1V5yJNNEhDvCCUEQ6fG3Ypch4TtrNLNdls+uGgtI+qX
         NN/3U9Ram3RBMU/F6rVxysBxAszLOQmjifA9q7T+HZArP6F1H+l2DCv2hRQY1SUUcOHa
         1cHYiHc+Vm8jKPbdk6wZ8q9F5dXYchNGfr/A7tptlYQtCtrr9BL1k3c6sfrtSu0erYq+
         XG7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397813; x=1797002613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcz+xjpPf5Nt61O8taS3uDyw+tU5iNX69eekYxoJj6E=;
        b=YlwgOyn1E21mjmPs2vnVDHBTymy9fQnkW0Ll/Ex++DH7ICF0PyjZeHa7AVxtcn0hl8
         zTcUuVjDcHurKq87vsoQTZKXBDxVJa7k24gjnNiiV9L1O53tYhZ7lZ/lEOMnqJgoXaUO
         ByXPTM80ujJK9KH639U4acmsLrBtFMLd7qWlHK0yCngEQSFJlqnNmLwekW0DCAT2fTQk
         YIQe0pRr+xRaB/ptEz3Zm4UiUxDTBP8VzCvo4wy/QbdqkLyYamdKJeZjkcjxh6LAowhW
         7mpKWznpNcS3iQJLf5pGFKJZhiE98Cx/jMPUyvLnJfeqyZ38wkcZ8391SMt43n9VmHCB
         Uvmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397813; x=1797002613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcz+xjpPf5Nt61O8taS3uDyw+tU5iNX69eekYxoJj6E=;
        b=bsY4qz0rWmFVeo2aqQiFZ70bz+yOzBByotdTVp2S9cCoSUIajyUKKI++VwethOxUNW
         lm04fZsM6+XRFTIi0S7kFwpgT6ExBnI6dwHthm1AL126rplCRkKeJ7TL/U1KX7xWowPb
         q4O778mtNX4Okj/Bzfid83OurQryLnWz/LIH3c8l9kDNHFxQzQuw77CIsP3Kbn76yy5x
         MefITwScsvvxN2XhOGJt5C0n+xQRBQFBQgu/lAjBAXJ8+Jo9Gxg992OyOk7s7vpTB5GW
         wIbwuI/TDiYH0Y78dqNjrywibD4P55fufcGmemW6FA8lt+8KROjv0ZQSyW8KN0i8NQRw
         v2jA==
X-Gm-Message-State: AB4q+uHbGU+xMiyS9/tHMl6Bp1bwODx7MkcI1og3ur/xBADcrii6fnkd
	8ovFsNj3gapGVeHtApx602ghlXbh6JEuXrzQRtipmFFOpeB3GY6csdhbMa7/rF8GxW5m5Qgngra
	gQoAgxVHjNj2ur1YmM3E96RKxuh4uX58=
X-Gm-Gg: AZFdTZfmV9GMMXVJS4H52K1Lxe7cvwXN2+CTgNUV3c4BUD1BuLBdBNIGXmNKgIpqpRF
	LqDpnbWr+9krjDlFq0JBu0Fa430932uZ8YEwPBnTsD5M4yuBk6xCnGr+Y06d6HVivKph9vlrA5Q
	nUy2h3Vdx2kxcnwHb4cXl+b716aO8M6t3JKNt+2AafQ1kDkbSuN00R1EBb56v6bJUdjtXxqvRt1
	kSjYxnvzbhWPaHwaAP4OSg4ScZUZPjkeZtYl6T316t0gSuZyarWukLOCcGYB4/khtLZWyc+Dc3T
	sYt/+5idBc/F3n3Hc3zIkkmwfgMHOy2cMokixxnuv6ffd1jMpDqKt1Qsyal/ZqcRFmTufuEBcSH
	kqGyuhRRzbdCVoUf+h8VQAWPgYuLigHiv+dqfZe4WwkrrAEswvzo/GkeBil3DokgknAFc2N8hHF
	b22o5pcrByY92Lvy6lVauk3/CQASdQFa4XbaL2GqB9QITLT3NZfARDtOz1
X-Received: by 2002:a05:690e:43d4:b0:67d:c255:9bf7 with SMTP id
 956f58d0204a3-67f7246aeb8mr726793d50.50.1796397813205; Fri, 04 Dec 2026
 07:23:33 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128021848.3616395-1-weihong.guan@gmail.com> <20261204040846.786366-1-weihong.guan@gmail.com>
In-Reply-To: <20261204040846.786366-1-weihong.guan@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:23:19 -0500
X-Gm-Features: Aa3M54qO_CSlCO7JBz50rlmHdyQtp0UCEK1hrjAwmvDhjesjGa7wZjNRhNeQ8U4
Message-ID: <CABBYNZLacLbzyTdMe38zW-soErk3BpP7Fm7zqik7PF81bm=Fag@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: hci_sync: Unfiltered scan for peers outside
 resolving list
To: Weihong Guan <weihong.guan@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Kyle Pepper <cochcoder@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Weihong,

On Thu, Dec 3, 2026 at 11:08=E2=80=AFPM Weihong Guan <weihong.guan@gmail.co=
m> wrote:
>
> Hi Luiz,
>
> Gentle ping on this one. Following your point that the Address Resolution
> flag shall be set whenever LL privacy is supported, I proposed a v2 in
> place of the unfiltered scan: set HCI_CONN_FLAG_ADDRESS_RESOLUTION on the
> params hci_explicit_conn_params_set() creates for an explicit connect, so
> a connect by identity to a bonded private peer gets its IRK into the
> resolving list.
>
> It's ready and tested as described in my last mail. Should I send it as
> v2, or would you rather have hci_conn_params_add() set the flag for every
> new entry?

But we do set the flag here:

/* Set Address Resolution if it has not been set the flag yet. */
if (ll_privacy && btd_opts.defaults.le.addr_resolution &&
device_get_privacy(device) &&
!(flags & DEVICE_FLAG_ADDRESS_RESOLUTION))
flags |=3D DEVICE_FLAG_ADDRESS_RESOLUTION & supported & ~pending;

So I believe the bug might be in userspace; perhaps one of these
conditions is not true? Note that if we set the flag automatically in
the kernel, userspace setting `main.conf:CentralAddressResolution`
will lose its effect.


--=20
Luiz Augusto von Dentz
