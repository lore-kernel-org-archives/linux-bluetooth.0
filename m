Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006158;
	b=O5yju1EKvx7sxXtkyz0JX+fTFnHkdhWwFfxiFatuqDw7aPa4CIEBL2uZNUTGBg6E06qS
	 0KVnbF7A0P9BmTn1qwvgXmTeqqgUDoUyzSXr0u2P6jTb0KUyMoJMnLbNFBTI19b7AdVS/
	 m8Jo2n8S4Lg7qI9oQqy3wEjOmsl7ttd0ICIZSc9NEBz83eedT18oo7JSTDN5xRrpbb0nb
	 CiW7bTQmga89dwbGzJEVsiQQuYxLoIldFUTlVsmXY6Hu/4mW/0CEYa9BZ6jlZQX7XYhsO
	 HD0wP+5MN5EESqoW1bI5UfRu0K62OSJULP7G6N0+V0uXjlvCI1qc4sH0YcGRB8Htyiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fjd7VeR5+4xYoD+w8XhN2Cr8OHdfTtnvePJ66BZ3RH8=;
	b=MPYKYMuSnBZaOe5+dwlp1/mNsGNixV1fCUvmY+a6H3Yrcak0pUUY0a2OVP8pFFh2jdJT
	 bTeQp8pk+MyMZWLJioHwPZ9Cf05xYoorLqgfKuoa4GehrX3l5GHpGQCxjAxSd6XWlBo8M
	 LEkMf/wGobcWI5zHggQVMyC53pN1WBQjDGif1jEsAVSdKzzFZhuve973iRiQFKpUTyW10
	 Bhqpe19gi13GtSMCYS+HjN+PwhXNcS+JJ4evCNrgNs36tldIENEbg729Eaq2Zv0HEVLnn
	 djA1y0kXFaG/VGaugFbrhvrq8zN0wAKD+KUoQjD5aBKitF11E8/Ash1VOQd7kxx9/LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8oigVs2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952A0606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8oigVs2
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b2d14968c9so9948527b3.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:22:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006157; cv=none;
        d=google.com; s=arc-20260327;
        b=MeM+zdfCo6daQnsRCyGm0WZNteU0cO6M9TAc6MIfybGonwXQ5o/1uoAvUAKpNGSKOB
         L+DzNMQJ9xglMSwnnCPD5gE5u9N0KKkQfSWslpfoQB7HzwRKdpQ+Zu13Lo9PrtqApJNu
         eQchlzLS9KPRQB/SWHm94ejV/5i4VCMYrO/OOlapRFKUjQtKWi4oRdJqLmJ8VFYPojdL
         R+3+BIM/c40v+aJ9dYCSA40I2gFUwcJxEx0yjTP83DpR+5ugR1SYc6M6HASPLp2pp6WV
         quFnnvVhA4fXp48YOno6qmpuK3xqNOPW6quOlYxtt7AMu3cZM93J7+MI3rbczHWWewQ4
         UBsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fjd7VeR5+4xYoD+w8XhN2Cr8OHdfTtnvePJ66BZ3RH8=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=S0PXESqFtfMtgEtZcRFvGM+Anp/xHuRREycU3uczwbjcfUa3hOWYCJtXNooeF4aKJS
         Scop6sUO16b3c3kTP5cDZaiXem71p8sS94vZMA7VLreWZZ+Z0PuBbUk/X2KOEYJ8Dh3Y
         ryPV0dLggRVojqDQUySmGVBiFshaA9xjoPn7xVYGQ0e9xZQpDyhA/ly7X9lEcBPb8jbw
         27HVbQbw1owuDK0EbEdZzuB8+5vdjruc/qvdv2KayQc5xHLJ4wNGJRPEdeGKd4a40JsL
         aBi0Ng0uBaPWtelAEbO1v29QPt/6WENdH9FWXxY78rmt8NxpnhFrWFrhdZ6cDvHz+f7W
         r2Mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006157; x=1797610957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fjd7VeR5+4xYoD+w8XhN2Cr8OHdfTtnvePJ66BZ3RH8=;
        b=P8oigVs24kLJJHONAlGzG3fEUpXErhirsguCx2lL9SS13USVVr7Gx1HJJ3JF+Sjriw
         y9LfOJ8VetGZ1eYNzAhWtV7+Q/MgEsuypIB+I++D5ObavWxbRs3aOoOvKQ+hXSOvCZes
         aueRPS7f09/a2gP9qoo0bP2uBg6lc61ywEXzID+jRRdJ6c7JquQvtvyNNlEsMMo9NVIV
         4YWvhkodLiM2TFiYljQRMuljFC+3SCvgXhtlI0KROmCdz/GqeKr8XpnEX+Vqt+IpE+xz
         ZS4O9kDiD2zSPeiuC6hEUyMH2KiKat3fI/aM7aXsk9GynrsCFpCR8yFaKPi77XnzuJIR
         xiBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006157; x=1797610957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjd7VeR5+4xYoD+w8XhN2Cr8OHdfTtnvePJ66BZ3RH8=;
        b=trP1shmVUSyWbYxxFlOTzYAdkCb6BYeDGMJMEJdTE0CSe7et+JpOpGTNpllm51ltZR
         j8YcieEYfhJ2vdSAFJ5mR/glN95UYjv5RTLbyzMKXeTM1B4LEgb1DqCdsHpgEOfboks6
         WEEVNAWiL5PrW+269R8diSnDqou7H77LhU8hwNCXWwg5anReJhG9zPm/uZROHL/AG+JE
         Tm/9LFjuXVTjq2eNMY1BQA5XW2vZq0A6Bm++Ys+GV/t4Czrchdq6QID9ap2pkJW33CmB
         CT72VD71doo9yuNSOrHatfS5OIBLYNTPB6tqKNohyWPuTMCfR2XCLnrxDQpvq+wXs7tW
         dr8A==
X-Gm-Message-State: AB4q+uHidssOwIdicYJRqU8Ga6QrHbAGmrASDp1bRe9x4wsb1Xr8p2D/
	DkMclhKPiXvmaHB0AaslvSFlw2v+VgBNKr4aNjyFWl+1yvud7nEFgQlepn0hUfvxUqjtEj5r14+
	ZsO5iUSDdvOErY0A2bbioz3VwUvM54M//g7OVo3I=
X-Gm-Gg: AZFdTZdwK7hYKs9BVTytzZbuvQcjlM8PPE6g7/466cRc9A7X3exiwwwmtmog0JtAWEV
	3Kut1Jw5Lfbf5+PugAi1l33zGSTgAFBAZIo5rzYYVRVl7XKMTPiVgM1xmpnSqoBA8HTHfnKY0wJ
	HXymYzNIK7hF+gLu0U1XjE+Z2BBfibfO0QbcVEUeaBv5aeCE8MKPWrOoVvymCN2m+3eghFSflS1
	xfomot1KWna+OU2UEJ7koeN4ZJJQKgOvxEbTjzjwzzLMXUu+5kQH1aJOGqea0R18LF2uX5EvQo9
	btM+jsIPRidjm0MgGgptok6WrkD+jDShWLF8doVyW4ma3ZcRCduIz+nmR78f31JYonzsucwMBmm
	Vc36j81nb9F04CdVASdkZafwX9itUDqi/VXPfJ5B8DM+i/qwakgYtWbrx8cl1UE6pnfnH2OR0E5
	ZtpD0ytQ7wFEeNlONCzdGfcXAZlrbY1jYjGIXBf2GIgQIBSxzjk3FoQrH4m8Y=
X-Received: by 2002:a05:690c:7107:b0:8b7:6073:2114 with SMTP id
 00721157ae682-8b760733099mr15037077b3.28.1797006156529; Fri, 11 Dec 2026
 08:22:36 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210103224.491173-2-simon.mikuda@streamunlimited.com> <6b1b59d6.f1ac4292.1731b0.7e81@mx.google.com>
In-Reply-To: <6b1b59d6.f1ac4292.1731b0.7e81@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 11:22:25 -0500
X-Gm-Features: Aa3M54quUho62f9PEsD4toyXRkW434WliLjiej-f6nC4QRWX_fYlSRLlKCFoVXw
Message-ID: <CABBYNZK9-8RC=YHJ1_nK7dAbpSVMyWA3LgRrued_1sgLDpCQ9Q@mail.gmail.com>
Subject: Re: AVRCP browsing fixes
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Thu, Dec 10, 2026 at 9:03=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1238143/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      3.41 seconds
> GitLint                       PASS      2.35 seconds
> BuildEll                      PASS      13.73 seconds
> BluezMake                     PASS      192.94 seconds
> MakeCheck                     PASS      13.01 seconds
> MakeDistcheck                 PASS      107.14 seconds
> CheckValgrind                 PASS      227.70 seconds
> CheckSmatch                   PASS      180.74 seconds
> bluezmakeextell               PASS      62.60 seconds
> TestFunctional                PASS      927.12 seconds
> IncrementalBuild              PASS      217.27 seconds
> ScanBuild                     PASS      673.13 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3020
>
> ---
> Regards,
> Linux Bluetooth

Copilot flagged 2 more problems:

https://github.com/bluez/bluez/pull/3020#pullrequestreview-6301724852

--=20
Luiz Augusto von Dentz
