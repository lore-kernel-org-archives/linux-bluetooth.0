Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210482;
	b=s7GKjE3EuJhixCUMXwKLy3/xIGgcKtWS3ZCcBXSw286LKCle0q+sN/s0DBGF8Ej1mc/A
	 x9VH7aOrfwtPhwfBhd+4i0gloHj6fHcy2gUDsaIcWfd4T7UJgYP0TGnkibVx51DsZmFMm
	 c8pQkT+DzK94a50ULPz7a8bBfwKn3Xxhn2iFjrIIcAtTdOHJA80UPKNYv1vGYI2LTW+Ef
	 6JumhnJ+Ikdq6A4XlVL6pFdk8yQ93SAMJ1XpxQ533+K1K7SdHyAgncFhEASfXLRf7xSXH
	 K3qPJ9eCXlcIGK9Xsr3Worh1hKcKwpPVtiPNRAhxOzyP8waPFasp/kl+oHS3PTXYXlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=nnVfWPc15uU+Ati1AmaoNnb6CYSBVS9JXIhe7yZFMhU=;
	b=A2Nv6dq4WMVLEYE749+x2bUt4vqRJYMoaWl7HWrlpHPRFSkM6Gg40JLEgOK7I28j9G9l
	 sFHuGH1LXy8w2aN1ADY2rJftlwzukLI0MRuR22ZpUOVH0sSTYP3LEZlzwNQmA0ylYO0nu
	 8S0G0xFPQm7sQjuXZNz4xpQTONFxG/Jj3vuj9LJV2nOB4VUXRpWWsBH62eK5U2+FfC0qX
	 se1Cl/qTxSA2xHihlty8FO5RIHvy1mBdDZSvrlo+jbJmChPNiNBlHjV60qOmRBfmfAhby
	 cpLH4cQffU+fWbiWn73TxCHzeWxq9pJLkGbjZSrL9PGbMW6cx5LiITUqCfHgrtVXJMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs77Cd8h;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0992606A33B
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 14:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0992606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs77Cd8h
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b877050391so1858832a91.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 06:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210481; x=1798815281; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nnVfWPc15uU+Ati1AmaoNnb6CYSBVS9JXIhe7yZFMhU=;
        b=rs77Cd8hQvT+oa5CmfuFM9xvoPE7UAQj994b8DyuDRX46/ooeJysolSLW1Wk5su6Ig
         9imcEe4hmMIq693rD5H302UUtFJ0WWHSOANzHf3Elcbyrxq5Yh+YV/ZepMefxkC17MNS
         juJLKzo1kvyDHdb7VuT8pwUv/BkO+KFh/Cmw+nyY1JygXTmh/JFs+ntbeXySJt4ga4Lm
         p0HsiEf51zXcxHklaeAWa18mWnpW/46ASK+HNYU3FyeOOIlGxwO3Gvyqxi2CL388VV0r
         j7UeCDspCgxlaT1HiCAqbEmArdsPnmaAytg5y6Ry2N/mWJX6DcYCpEcan65EsvJNVQJ6
         QmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210481; x=1798815281;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nnVfWPc15uU+Ati1AmaoNnb6CYSBVS9JXIhe7yZFMhU=;
        b=e3MU8J0G6+gazI/Y0Cbi4V4XjvU0eTwtPTr0Mc5l4SHxr1Ab73Qd2Zpgq0eAbaJCjY
         78b+RJAT/AL4sqvg5aw+3nvSehMQW21eQZmBihW9a5pDqG8oYNnJm2qP5/+FGTdOHGrN
         jC6qwio+KPISA5Se5z2ORQaFqkwTwI2abPqr2qOztDc4x5gZsx0UHy4jW8NsBsD3yDu5
         SBl3qKKNCwCkOva9mQFFmY2NYlRIJkqYoGWWYB/kVQxNb3tCnZONhSSaP2OopqIWvQnn
         nn1GhJndO7Mh6qw6NUp5rpRo7R0c9EIjjE5W7rX9Bv4lBLRt1mwVylzfyfmagqAwjCfh
         IIAw==
X-Gm-Message-State: AB4q+uEfklTySevYtdlFHFVqMc4vOEeka8i4+AA2HTnMDYGGCvjUeNF8
	iMVOITe3T7L74HG6yorFGzNnJ0/tScfcKZOCq8aH6Q6ar7JDrmjTHrelmT+s2Q==
X-Gm-Gg: AZFdTZfsn49N1bGiH51dpTAstmtdhg1utXMLmIwJdgWWWkRU3EpMKrxyvv3sAZFbdJb
	kogguOiyHoLZV7z8DZZqX/qLsRQCsQsRI3che4i7JTkjS8ufgYEyAvSY+LkN0AeaLUSO7uAJvUS
	eFZfQcXEkAA6ZZaiM5ezAbVQGKzzv+/WnR+7Rk3clcmqUm0Fgq5Ijx11QSsMi656Z+4vVIOlO1G
	7g2grwb0cJomE75x+3bwnAENU9Oaku6bOcLhDlMXHl67QBOmQGkQ1oKRdfKEhhT9JvY7Hvu+G0z
	RiOzAkudmrRGD/rFnqtrC64JU4AIttFrBWDcW29rWjvH+gHzS53VgIGQ65ljfBAUKRIcNwED3U8
	bBvfYaMah7QS/HbrEuaFWFdcLqLnUmL5rgt4W6AOfyWuo8geQ/a7PuO+qEPDTXPbt1XyZAvPsrt
	SoTCMgIQUhHmNqaM+ydkh+YoDPEbrecgHNTRz20/4u9tl0MVUEzmJOuDYU1b5njqPk/Tvvguau0
	jqsH/IQJzN5zNllgYCLAatoCjQ0ZjPJxgWQ4QVuAIW1xnRlwN4VkMZZL4lTaiwd1NICLotbhWF4
	cW3k0c/pL2/1DFwGsnl4MxzG/i1atY6/tRTNFV/8rtoOZ/WvBQQgwaecSBwZnIA=
X-Received: by 2002:a17:90b:28c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbbb6be043mr6207473a91.29.1798210480915;
        Fri, 25 Dec 2026 06:54:40 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-126.us-west-2.compute.amazonaws.com. [3.42.157.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm33505458a91.12.2026.12.25.06.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:54:39 -0800 (PST)
Message-ID: <6b2e83af.b0cbb058.3cf4db.a158@mx.google.com>
Date: Fri, 25 Dec 2026 06:54:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7265781160008679156=="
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
To: linux-bluetooth@vger.kernel.org, akolesnik@astralinux.ru
Subject: RE: [BlueZ,RESEND,v2] gobex: Fix utf16 leak in g_obex_header_encode
In-Reply-To: <20261209204316.206497-1-akolesnik@astralinux.ru>
References: <20261209204316.206497-1-akolesnik@astralinux.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7265781160008679156==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,RESEND,v2] gobex: Fix utf16 leak in g_obex_header_encode
   Pull Request: https://github.com/bluez/bluez/pull/3012
   Created:      2026-12-10 07:59:00+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============7265781160008679156==--
