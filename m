Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811115;
	b=p6DzmK7kaIKg2AuRlaZ3/1tL1I5IOTZrkfxhUF6xpfnoDV/oCWtde84f7twWiQogkwZ7
	 Xa3Jo7zSudV/DwcPsoUxVuihuVLxEhipfwIQkE0wCYwFyQK5okscM0LzUnUWi/D8OyvIi
	 CBKp3xf/5VyTzZM5x/eoNl0yWBiCyVG6FGuPfBs126/urZ26N7/0bbc7yyrhOoTUdumJU
	 r00YF5CZxQL0c3Lge6HbV1uR/3mHq19yCb6yfDZFK1tNUAO8bz5cUyDHyXfLmoWh/ZZYK
	 35TzHktNv5kXY5/Opfn8GcdF/68hEgOKEgdIVINyXRIz13Kxj5ttUYyj947ANPTuH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811115;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=ovheRZZrHZr7FWd2Diiu5t7ygN4aTHaj+76tFHJnIi0=;
	b=3AuDxWX5zaFyU9UZ+yjirNcZN6hGczxLKT9T5bTK4RGsmOK21Ciw4QqY5SxsOcLZqllW
	 SB2BvSX59B7OSDrSBYnS2YSo3PjiChRK1bsP1Ah+9JQ1KuS7kK9XjdgVX6RMPLKa9ZAcT
	 Bp9nJEn9fRXlqSU8/Ax+qftnpb98J+HEJnyFqCK8HjrRpy8aCiHfwqlryFOHC/Tqg99ww
	 fcC+FO+1oMtbwFpOelkbRUYONL4si4g5ZBdTWIIX6oBW3vPpkslMquXsH1yAHtHNbh1mf
	 2JSd+VHRub8CrqbqMg+N4mDU2V94N0wDD0KLTqxc6dOB8htvRFbz6WwGS1eyCRti0sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lO9czgTn;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1DA606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 10:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=lO9czgTn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811114;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ovheRZZrHZr7FWd2Diiu5t7ygN4aTHaj+76tFHJnIi0=;
	b=lO9czgTnt/WhCJW+Dsx3lsHMKskazFk6iCgpfEzzxNo54/H69cq7W7I3TKfdRk1O
	CqB1pBwuEhtU3MwxEddz9uEqhvz2IrUzTn7zQgVILY3kDSoxrDHAIqnsJ3Xoo1sQTdQ
	SlegjI932l1VbdXOJwP1CoE0us7YiST2HSSdJ2SM=
From: Customer Billing <support@mslogicmx.net>
To: linux-bluetooth@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8C?=
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a49c5c7-f571bffd-6288-44a1-abd5-237f8193732e-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:11:53 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8D
