Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618066;
	b=aqtfLcHhxnnLFiFGIDYRSdIzSRm7o6DQcnzZkOpmKBzjkSnExZBjNWvrQg/9nMUA+hN+
	 Nc1wS1+MlV6YAtVxwFIZ68IJ+Q/6PU0ERoYuqxLOsz4yt6TH/Kwy5oSZVuHkgnCNNxerz
	 4GiiXnlhA96b/0wvX19QHhqlCdvRPCLT/BMXgloQEbj4uv4l9wIvthCZdF4fpa5M27wHD
	 uVMFzB/Jl3fGEp1ak0EWD4jXlcbMPOlwdDsZhND5gVUXzEOswpuUktWHfHxWz6TVWvWbS
	 vrQDb6EkTVQZOxWCcVIOx6mmlDJ3lzkNYYlPYJ33FFCFdnfLD+OVBBVyVgKmzBS00FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=rBWouQ8KwAykumk+OQQ30xf9Agc5k6rggnzG2aVVFOE=;
	b=E0xx26TPo9aUnOBAtRJwA9Dzt6DtVTYeCl14GcYOf7yRYLENRP88m8Dwk0oMtNfaIfhi
	 pu3teByQ892XpxRGUhdVMfLQXBd7d1DcHuVThniUH3gwnG5s1dpoE0yciOmkEc0y2MQun
	 s20OG+lTj/TNJZDXcWjSMl/yNxX/6qCtMaN9yMK9FBGZzDxQwp4Eeth2uJO3fH2Iwcg3a
	 13TZUiKrzh8jsBXe+m8zUZwUeTMA1el5hmrACso3QAUmyM3aMa/P89ZYXrHXIaFYF5Q1L
	 JzWahO4sVuzXctWsVOU9mO2BDvcYUGOBGPyMCE9yfn08npKVh9aXLsZrMTTHi/FI3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTs03XOt;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8020A606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8020A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTs03XOt
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so993050a12.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618066; x=1798222866; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rBWouQ8KwAykumk+OQQ30xf9Agc5k6rggnzG2aVVFOE=;
        b=uTs03XOtsrQNHI3vuMPNdIi3yoOM1v2wr+LYZ0Jqbrekp7gmwD2SbZ1SlnM4NwXwwT
         d1RMABnAaMyjkOCGp+8nU/Nbaa41+jBzgt5R/jnsMJCcQHLSBeaxooxPbJsruLHGNHwU
         IUwpWIDA4ejgaDD2fEuzzTCYlr4xthIUS8g8T1Z0S8y1SXEouttA5E+9G/us3D5JpiVA
         RCdRZZF4N90tMdc6XX6c5KSM2pldrxRg0iXBCiZkZUgNrlP6enSogSqpv4YP2KExuyO5
         WmlqEfrW1cf/fdmMpn4k05Ns0yh27ANW6lA3m7US0BxH4JoGWMeYTXhKLU/S5zr30+iS
         8lOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618066; x=1798222866;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rBWouQ8KwAykumk+OQQ30xf9Agc5k6rggnzG2aVVFOE=;
        b=GjsVLklYZWVxZvMhR9F0XPaQvLqsexQ46ZCAVu2/9bMJeu9l5Hg28arXikQEafac8Y
         uqlCVzFcOkMe/R/tRpB0PmoEs9mkMND2vrJ2x9Ic+aIBHbmhktH6DvOhWkBngZLYhDVI
         mlJu47H8q9ZTpH9qCuO6wj1z+nEEAv9dlxHVhvrS+znlttvgIut0Lwr/IqZSYCXKiSzV
         DNuihZdV9IZ5Qf21c73izAVpdwx1AgJ8QJQEFDpSbI0KhNA1Jf93AppcLztf7d1ht3FE
         0syNMSxLrPqRGq7A0CTNhL5DY7EXgvG3ps+VlchQIq7q4WeQ8dl303HcM4/TySCRtLuy
         Km1Q==
X-Gm-Message-State: AB4q+uGfYXCi72n1vf+uCaZ87Ce4vE87D4xBZN50mIcq3JrGFvzOYeOk
	ssVdKwMmtu90dr8H/BY20k9AQ9pcf7adjcB1LgvTv5P32IVozxKPZ9YFeKeyEA==
X-Gm-Gg: AZFdTZeHzJmTiKXgel4HiRci+tiH501CQA5QXmNujBXk/gfXinXh8wE3izuBYlVJTVG
	F0UxpWpCYdeVLqtapxu3xLkVW4+10719VF9T8qPalQ1sR0MrnqwqK6d3Gv7dgKbObEolSQNY8Nb
	k/hE3gpBJGiBYe62TGdvgZG5EJf1VqQIEb8ES6+1PoNtFUz6776NEeEr6SV2mINkSJ3rRNgn0b6
	6bM2/vVQwPNBByHhPxNwIJyYF4UCTIC6QFGEaxxmwvxVivdK1tpQat+I5QI2z1GOLBb3K3KAvg7
	kWbDSVhHpYwheWll/coV866b6EtGzc5eVq7WRl/CZ5a9uPzVlTqnFuPAS4hJ2bVEvgeYUJGnwoc
	jk2bYu1eWYN9Y1/UEVBzUPvMR6Os6tJtzPCvuBERGnfSKQgbzr5AHQodKdmPBFiIPLN/52cVUn0
	KutPJIuF6/4wxPDwFviUnKjuXNPRwwgiXbwH4QZotkkMlQYqh1KSjgG1RIfiKQ5oBIqz6XqlMp1
	q44VhwNgmmxH79BnkFmFJ07HADDYTXNMcnr1f582SvL6JYHS9ZuryMeH8507+1V6p/5qXOSyAzd
	4W0kQw==
X-Received: by 2002:a05:6a21:6116:b0:3e2:b295:766e with SMTP id adf61e73a8af0-42b44ee8cd5mr3128274637.54.1797618065651;
        Fri, 18 Dec 2026 10:21:05 -0800 (PST)
Received: from [172.17.0.2] ([20.29.191.0])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm9367292a12.9.2026.12.18.10.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:21:04 -0800 (PST)
Message-ID: <6b257990.dd4ee9ae.315136.1ed7@mx.google.com>
Date: Fri, 18 Dec 2026 10:21:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1827063139810036248=="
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
To: linux-bluetooth@vger.kernel.org, frederic.danis.oss@gmail.com
Subject: RE: [BlueZ,v3] audio/hfp-hf: Destroy MediaTransport1 on codec change/disconnect
In-Reply-To: <20261203145544.153561-1-frederic.danis.oss@gmail.com>
References: <20261203145544.153561-1-frederic.danis.oss@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1827063139810036248==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v3] audio/hfp-hf: Destroy MediaTransport1 on codec change/disconnect
   Pull Request: https://github.com/bluez/bluez/pull/2971
   Created:      2026-12-03 17:00:57+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============1827063139810036248==--
