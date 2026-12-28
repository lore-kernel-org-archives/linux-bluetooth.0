Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487293;
	b=hu4uWQtG1nNniqdgyJj/N1CVpUTABc/VpH4jubMWtxuBZepbZ8vER78V8pT6Ymd6JwIb
	 Mz9hVSwj004yDwEWFAKn2cDa3n4Rzhgj2ZctgORfR3A6PNds6TL7WoWTCrOK7s0rNmoAb
	 eFKyZd+quMJDurS4IPf+guC4g7TFemKob0cma8D07ewjTwdfzaExiW/gQL3LZycNAqcH/
	 71jyqO6BgMoqRPcoc3i2YZNvi+I0wFmPLvLhIy30lB9KsoNDQNQzkXDAFVHd7PbvsWqhT
	 gJU7rpCqJTr9DTeuT+UPk5BrwCNnBjR/pm+H/7/KJRBa9FjBBcQxvAKvwFxAEsYnFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MYxCN03FdaiEdyf88+AEg9jXaYrhJ6HHVRfab1oIdG0=;
	b=Hkx8FGcs/dLSXAhDTaO5B2nGzoPoS3pw/TWYQMiC0euI4ZnU40Mw9Rzq7GbHUG5CSVkU
	 4MjG/otSdqTNztM0JZ4STNlfpBaL/B5QB97wKE/unMsOOpTZ7oAm33X5tqUSUyNcHXuqH
	 Q1/6MSomf+zAJKWTW0We61dxcJ2SHT+vU/a7J/n6AgfBI/oPMjTZx0WQBQXXqU3u1ZEzL
	 5MlnQVaGYHiNNhuI41aRWk2GJAW1yGkgKAPmh7r23Bk9aa6kmyrck7ZQveWhV5vrdE0Uu
	 Migc6SgrGryC4ggkMcejs283X5l+kLyhE+JvtnBdRdtYCnny8P4GjgF5S/kEq/Y7V4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t9YmezP/";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C834D606A335
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 19:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C834D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9YmezP/
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so8691656eec.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 11:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798487292; x=1799092092; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MYxCN03FdaiEdyf88+AEg9jXaYrhJ6HHVRfab1oIdG0=;
        b=t9YmezP/LmXMsaK8tudVDqyhBzLc+MnOwT0d2Q+68tnS9zkxcilkVS0IIJEpkMYQ7I
         9S/6ACMJ0XJHpJfj2Jn3IXwG+LeW7VgXYdmNKy0Pj6SQBXyNrbDDKvDOzNEzOg0VDAI7
         kc6hLm9Um36BVFVFE1p64baFHc84tU3NWmZrSEXGQ2vKoOzuC6iQ3Cp3haJnzwOfgTAB
         Qr3Q7Cof4xYbxPTtHgA5wuqqS2TvEn8Zc8Hs6QxGTi9Pa2xBl2C4C36TQSMaovDUylKE
         V90PQSw9UgMaxPpQd+Jb55AKMZl6uabp6Ej6NpBny57D6kNkT/0UXq+kRDVf22r4yCah
         xSTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487292; x=1799092092;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MYxCN03FdaiEdyf88+AEg9jXaYrhJ6HHVRfab1oIdG0=;
        b=1sYmpLVTBl8kOpO1bDgQs5DyJSeF/X0eadUGus/oIscYw2sk90zzFN0SlYC7S31+cU
         0BvO9fE313cZlTD3l0KCUhT/1fLUZmGTopqvGtRYfxx25yLQ8VGqqiadxKPbcrrRSSiF
         gugwFpubikBKozzrzIVle1StcPBvwerumDM/cG8JOub1au/8K9p/kFiKMqvC6peyhdtO
         ogCOKye3Eswhn1xUCzwHsnEWipQ1xWQg6W9rcwt9oZF1r4FKmMn6TSUoUEI4Pc3oY0mb
         7lTx7R7C4QDnlKcK8ntIHRf/5Z5W39ST3d+MZg3tKv/jPyjby30KhCz/HU1Lu0pHW+PX
         5pjA==
X-Gm-Message-State: AB4q+uGv9YvMpogVA8g7FCN9psvNp1hVSCskcX7kwYgBgqVUfDFe4DwX
	znaRyiNfCo4geTl8z/EPmRYY3r9PkBalmygnaKRc/KRHcjsUfL7ZWFrS9UIAIg==
X-Gm-Gg: AZFdTZeQqgh21ISXjPrfUV4FfY+gY1Cts6J8xAHx6/gpy1akou472Sf5OF72MXwqj0x
	kBOFzx1a5Ot/+ot1I+HFySR0jE3C4oFpj9i+14JwLyLzI8ev+ZmPCtWfzN03e98SsG5pojMq/gd
	3ojnmemAwzjVKSoP4l4xYNEMQ9gU+DD30GEMbjnhZ+S257DGbhHdhMk85Gbc93Tbo3lb8n461qF
	Ay+Gb7SbQ8JljcrtURJMvBQ2VYvjltLru7QtojZWMCxsiqwwL7cTMNhCato3YSKlqV86q4GSZ+Y
	BBudDIiIEO7HEjDWNSK8tuYbNqSL1B8juBTe2TgvtT7lGhOHtR6IC26/0slnmIuja101KrZov+l
	86/8x+q/qdSfQO2PUwfdZvwfjy0IVSHNcdJdDN+GIOaPQXDYTY1QvqqKiZmOCtGGOhohyJd95Yp
	qLXOnziZCdZbpLHt+dpBEZfmEWkE7E+GaYXMHbHJrANA6mryMqO1RkCRwqvYH8fsb0930e6Jvr5
	w+T+6t9Os5Yz0wJax3umAbh7E2RsVoLArhcaMRgKuP+s6Xe8tZcU1h6oeksSGnELNhgpwr/1oTC
	0PvJ5WDwwg==
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr28796862eec.27.1798487291702;
        Mon, 28 Dec 2026 11:48:11 -0800 (PST)
Received: from [172.17.0.2] ([20.168.140.185])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm29569095eec.18.2026.12.28.11.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:48:11 -0800 (PST)
Message-ID: <6b32bcfb.cbe9c138.3556e0.4253@mx.google.com>
Date: Mon, 28 Dec 2026 11:48:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5659554738385548187=="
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
To: linux-bluetooth@vger.kernel.org, riverzhou2000@163.com
Subject: RE: wifi: ath11k and Bluetooth hci_qca fixes
In-Reply-To: <20261228162657.6682-1-riverzhou2000@163.com>
References: <20261228162657.6682-1-riverzhou2000@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5659554738385548187==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/hci_qca.c:2261
error: drivers/bluetooth/hci_qca.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============5659554738385548187==--
