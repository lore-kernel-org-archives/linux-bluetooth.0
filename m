Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827661;
	b=119TmoOf8VPKd52chGz2m2c1H2YZhy3sPBcNlh4UIVbGAEzVziob5eY51ZX1L9sYaGBR
	 czPZfyl6oB+1+vdWo/nN57snfMYVKyDvZXh8m7R4etVqP8jRwEf3aB2aNqtHbrpMh/F2M
	 OGR99oryt1HFTbVdKbqRbEd3W+fTucy58gArFHgsuL0dZaYaqIIXw5ycU+ejDyMDXJyLG
	 jLaOUY65+KLvjrOp5QZ+p60lB6FtVMon9XNMTF4SI4j9M+slQp9m1SJBe5t5MGEnX8NUC
	 djU++6dUPucmL2gR/RXLIHyioFLKTPX/qgwNQgMtUFaSYvBiuWtUIdcIcTagpFrZJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ElEMjmTHijsIxu2+YJ20yEC9uq4/qojliaiRxEt8g8A=;
	b=tIuajObDxIjJu8s4/Si76GKwdpGrVuqh0DlVW4yPlx69oUGHYlr0ODIEdblJ1IQHqLi8
	 LS/CEPtlbRBxKjbxCtrxqkCh6IkrwB09IkKH0H4W0OFSdJHa+tZHtwKX+imo9jrcH+zUU
	 Q7DJu1tbs0+chxTnmefka1fnWZvvGeOB67AgXCYdRkL4XMDFZ0sr3baoloDN4wDjs7mub
	 sLBvkQLtKgJhRmeHsTiVunyjIuHINaPIvK5uzg+39Hj33/MAcGPqCRXetKa5rwVyeBT1O
	 z+8j53sl2bdOrWHWRuccrw9ij2550TX79+Cw6Nm2xZcuAoOqJ2M5PjjcsdCoc7nO7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ms5R9Bb8;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CCB606A6AB
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 18:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CCB606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ms5R9Bb8
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-49429181ce9so5371939fac.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 10:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827660; x=1799432460; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ElEMjmTHijsIxu2+YJ20yEC9uq4/qojliaiRxEt8g8A=;
        b=Ms5R9Bb8EarlKU11G2mQ+0iUK27dMpVYhZt5/0SWrIq7CVcRbmSAoGRGvccw0gQsTm
         kg9pRKKpNBElKrzWDcmNLJOiWg4VFZuUH4QGz4kAcN4R3kgyVaZE0Ra7XW+CdPikBtwe
         ya7gtYSQRpO/cWz6aUw7ojPMMLNrcZcAbJgpHGpv4mo/rrdUEXyNYsslYN7kjvwrwRyd
         N6BpLil/gueD0h+iYdBQxV/ZO/8ef4s3xViCIOydQuXrhoiYFsvxj52FbBC68Z1HymFs
         /LSeFkSeY5mbf18kkq+jdTJq/MAqEeRlbsjTGkBPjyk2n0TqTg2CuPytk/PSoPA/G9XS
         5jIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827660; x=1799432460;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ElEMjmTHijsIxu2+YJ20yEC9uq4/qojliaiRxEt8g8A=;
        b=KqoK18GMB8iXd95zEjol6SPLsHSq8F68u7I7D71Qa/O2clbNDnnXZKkwOA7plg/Eub
         DD/PAfu0XrNF0VQK1bWYH/0fJe401beBcbvNDi8qnVueelPqlsSRd3lVYafLvX8oShjc
         BTkRp/DvlL4MeBhKQlapFpl2/bJEmrBi4KAW0y0uVhPnlU2xPF89HxhgmUV1EoIogOST
         LPyYEwnrda4fQLtFTl5m6TOeYzc7+2NhVcwRK4utIXRQS/olPEM1yQdTKSn7fuASR5Ir
         5BgXCLD8tRdpt9m3LKv1S6IPfiwiu5DhVAouDxhqEoFky/KwjaIJbpglq6bsi3URXFGU
         LHiQ==
X-Gm-Message-State: AB4q+uGA4gxrOZEqPv1kpZXS5eSnzSg6GxPEbiJYJRtMJtrHuzliM0MN
	8EFuhnIawwbKpRFyKQDd1YLrUoeNv7uRlnK86Aw2r0/sVZMkZ4+sXLHY6YoL2Q==
X-Gm-Gg: AZFdTZcGT/+skQa8jFpR14E1ZTZNygsNkTFZH+DUZthfnh+8POLDjCqFe7+xyOoP1ih
	5VPAgTsXQT/4z7f2Lk7ZphJdVzBQZ75v1sLuidQv8ZOn6EgzZ/ciePKTHWHz0mVWXBbZnefpn07
	xZ98yooQp8ghBwGC1SlKdXnv5Bm/mQQi0GoBC9JwGU0zsHVJRGDl8C2c6G5fM8QNMJ5IikYQoWP
	oYdHsJinl8zB2irVLGARNHue+joUbkFBa+bwdw/aq0KPT9mIpgo/RtDofN0/gfRen0iM2APvzpl
	bKsXN3tdMtNPrdreH60+IiyDLO8JRKbipsjl4DDapDg3AF2/kEZ3hE/8YiNmIf4eC6SYMBlJlS3
	zaiU60H8p8lAw3tbATJnA1hvPWp9jSYRGbQ56AqGyj7n/HlRwVz/9kPuZSNgLcs4i/6ruFmNLkm
	wvdeJO0za1/knzARsVddIqFr3XqRpq/7FFGyBsFI3gYg3YJYDUiCHTr79OOEFsVnPp/X3vhLIfp
	zR58VmXEY4FAzQNVoMUMWCsvoDjpH4hoZLMQHEGgwX35KhaQKMToPvSaoXvnJI+IWFyNrg8JCsb
	V7DU79O+
X-Received: by 2002:a05:6870:c250:b0:4ad:5d5c:29f8 with SMTP id 586e51a60fabf-51a787d7277mr25630826fac.53.1798827659622;
        Fri, 01 Jan 2027 10:20:59 -0800 (PST)
Received: from [172.17.0.2] ([20.98.23.167])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm29341296fac.11.2027.01.01.10.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:20:58 -0800 (PST)
Message-ID: <6b37ee8a.b7dfa6b4.56039.f07b@mx.google.com>
Date: Fri, 01 Jan 2027 10:20:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8296735701565450939=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Discoverability across suspend and resume
In-Reply-To: <20261217173347.918467-2-luiz.dentz@gmail.com>
References: <20261217173347.918467-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8296735701565450939==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       Discoverability across suspend and resume
   Pull Request: https://github.com/bluez/bluez/pull/3066
   Created:      2026-12-17 18:11:09+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============8296735701565450939==--
