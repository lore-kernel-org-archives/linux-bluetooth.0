Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204501;
	b=2yBF+/yOsjmI+1hZ4TgMzKmGDonP+jxMMMMZK2wp+KZ1kd/XJb/SEME98BtQmjYbGi1I
	 Gi+gRzIJxnZKBGr6XtGyLPYGWOwVyDU4pgIXxOTehSTcG+baEEFixebwr9T9OaQPwgQdC
	 HNUpH3zydmCN9w5Jpo11zXTcr8k5I4hXu/P+p5M3ql8XKTBcdCgaKE2X/UezXVoOVtm7s
	 eoeLCQpqlouFFVLxSddKL8t3fXK+NPnSI+bHz+IqbhSEsao8KBSVwesolwIrnz7r7wI/k
	 HpuxKJsGekseaBFRV1WGzqtk9VDfTJESN0GkJuBYQoCQeZzw1alD8nLOO50BWPkX4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=APE7Ud4Rcu9lq6rn+fhCfDiTJUP8PIon83P8VxzHfxQ=;
	b=gbXrGSUJjRqDA+yuzwIZm7jlbX3EOoa8vig745Dt498C9aHH4RVgXayj2uaonTFmByK9
	 7hehfNI5ffDbFcgAu3WDdM+araxoLhLDhEDAJwM2GFObSVXNR8hbpITmGKc2L2mqa06QD
	 p0W+bI0GJzo1NdU/N8wQTu7SrfijioIuAeW8NpAqLNdWkceYxYmRjdRiWIhQtvEdR5d1J
	 rRIJO6Z/hMVUVQxYHFD1jaPeEFG8VUjziUDYphBiAHhdqNl2PoUskxT153E5GDIdXINKG
	 pmrabaQZHiUeFQ/NaCAWW5+aYUpSONmtaTsNe+hTI8oKCODN09M8K5K+zDqQVmQbTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oo2FoHB6;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793C8606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 23:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oo2FoHB6
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a18d15c4cso553417eec.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 15:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204500; x=1797809300; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=APE7Ud4Rcu9lq6rn+fhCfDiTJUP8PIon83P8VxzHfxQ=;
        b=oo2FoHB6K3mQzCPRmA3IfcLoGOU+w7k8O8AzRuPqBcWyszjI66RbzBdic11YS4jULb
         dH9JXGHqB+1HJP4zZk2hn1q7/Sr4xpIpcsntlitw2cGn/Nvu1prYMkXRJVmAdy/TeRY2
         v+gL6ozpds9+BI7f8/pJjK0/79KqXnryPayN7/iw8JGj2XqenBV0hx68+IWMl5YYQ0O/
         ctlr1TunBYq7DcjuDFGHDUtLdEKm97yiy8ixOqacLe4GcU9JFNpz7FABRFEvPzRSzJLE
         hzW0Vtju4m+sfpAmT2OtW53Kke8vfVLByPFiLIpkEeuzN6wxYR6kLDb/5MWEk8gogTTH
         p2iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204500; x=1797809300;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=APE7Ud4Rcu9lq6rn+fhCfDiTJUP8PIon83P8VxzHfxQ=;
        b=VLVjKZmrdT0XLhNBWO/PDYmpZvsrC496wtJy53+tAQrRJDXd1l85DQl6auPuPIpABH
         oS+bnP6HfjjRKrpkT+diS6NtN9hZ64pgaY4MRWfnL+/fYGBRXmNvyfEFxSwCotkq5Mq4
         7uA5KTUIop92ddkjJ56pI4GwjNg0Bl14AetiglC0zvanrtwQ9Rzo/omyhpSmrbUaeZb7
         sItVoNUAEOllrcyJKvKDLQ5x+uuqzLzD3L5l+V+JcHREDE2vBA7MNJ2ZyzZJA6pJ+wWx
         rss9D8qVJUG2UnlsH/m49Kior6bSctLiiIsANwNXQWh19coVc3nHNxSUifb9IjHDpx4L
         +2jA==
X-Gm-Message-State: AB4q+uEh0S8kRFNofC1U3nzFMIVRhWSdYen6fa1rfkMvI1/oi/1Jrq9a
	EpKPqAjVWIwg0yEo/v0Sqij46Rju8HWUxZ4eVMEgmn3vOgrBxsiAxGWen7i5Jg==
X-Gm-Gg: AZFdTZfvlRn7EeDS2L3FRmJ519Ds4EkbYtEGB8QJ/OwUn9Czf1Bqcse1t6LBoeLvWJn
	vQRWEqsZrxIwK3R+wXJLZt1dkMQCw8z2BFg/7Jp1BZNKWvVOqQ8aQ789oHb0DsahM1dUj96/EZJ
	MG0i7lSGN6JGXz+kT6yMDVgb0NOdzBfJb+Dzi5qnNhKsinCpwZdjEeo+I6DlV17HqOoeCcRPG+2
	3vvrbIV2q8wEBFK0D8fkilRx+id8IhjDR3z0Tx0cPSpznda4cLtC9lSrjp+6upQhymQ4xzseKE6
	0x/G60RDIbhvgOGI4UWwm9Gmcr08nqCyemFUsHRjC07Oze1nIVA+IOUZirM61wVrMDeC4AGzg8Q
	SI2f/IMx6H4weno279OYvLIskN5sTI1SKIVZ5wRz2Xlwn7OgXFgIR8NSvordnDHaQS+lgtsEStE
	qAkxPAj2SzMHMaHJ+JvXANN0sSoMqEMbhWjz+Y9omchz2DNbagb+WQNkfL+iDKs43uJ2klq6w1a
	lc7H3uKpBeYOQNgv3gzjbMSQP+62E39HGsTkf+GLLw4fDG60mgRaXtMjm1Bng26w8SUpfIIRCVT
	B2WvMBQ=
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr6926166eec.33.1797204500344;
        Sun, 13 Dec 2026 15:28:20 -0800 (PST)
Received: from [172.17.0.2] ([20.169.69.129])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm24035443eec.17.2026.12.13.15.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:28:19 -0800 (PST)
Message-ID: <6b1f2a13.9dffc5c7.3acaf2.8edf@mx.google.com>
Date: Sun, 13 Dec 2026 15:28:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0865600617890799363=="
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
To: linux-bluetooth@vger.kernel.org, volcmen@gmail.com
Subject: RE: Bluetooth: btintel: Avoid completing an exception dump without payload
In-Reply-To: <CAP_gZfJbt9pjzGnhb+K8Le1osVpZ_hE9WgLabapRNGShMRQZGA@mail.gmail.com>
References: <CAP_gZfJbt9pjzGnhb+K8Le1osVpZ_hE9WgLabapRNGShMRQZGA@mail.gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0865600617890799363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch fragment without header at line 16: @@ -4178,14 +4205,10 @@ static int btintel_diagnostics(struct hci_dev
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============0865600617890799363==--
