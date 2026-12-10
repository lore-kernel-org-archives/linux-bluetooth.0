Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=76.223.177.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899580;
	b=PrYq2Bc5eCk5cfG3OcSThuCMgo1AnBz2A3sORF9+JaCUoLUbPVSiPLa0HXH1U2GwxBnv
	 j7q3TnOEaLjAcPKXNVHhdL4JnXtP0PnxG3K2kgm9lO6B4eWfrOMX1YEI0I+bNc+UqV1x/
	 +VyInnewTIEaYFXNDbQN47LALHhjVFIWEuElnQVdu916uKNCbZrv86uOvLc8zlo2x8r7V
	 gq18uHItntLENeUC7I1oxOWqhNorn7qRbyoWWEteVXa1J88ckL/WOvBZbJcCw6in3xlhr
	 T7/AM2FoC2YUuA3QqooQUiBI37vxM1yjHqTz8aAVWIjVsNxHqf1j4MnTJIJzPCcxWuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899580;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=MAs3N/pmdGYa/4z/76qZZiCp1RynV+mKvRQHWTxvPAE=;
	b=wbkj1w4AA+DEZtkRM+RXfMlckAVQCFpw442/5MUAJVU+Z2sSwJC759JTF1P4jAfTPDOY
	 W9Kj/wfiZR7GUq0FqFZv1KebwNjRf7ZOOSH9EydOqR2jjy/Sx6Fwt1GIbkQKCWE3iBOP3
	 9wUpK0jSg+cZ/7+tWWlI1DQv63UyQhaoEclYKZP2GwNDhVutxKTaZyoDGH7Yp6HdtTiMz
	 zLMmcbn9Aoj6jGGm2B4IBhYWYHDRBzBAvO/VHShL68bRs4KN0XUdmNboqn6l4FYgiJZGN
	 U0USONqbFajT7/+hbme+wJMJcrJVrZxrH9LpqTKJiWedsVWw/l0Vcj/U3AHmlni68QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailserve.com;
	spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com;
	dkim=pass header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=DzHTOroX;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=qeUqUVPa;
	arc=none smtp.remote-ip=76.223.177.17
Received: from c177-17.smtp-out.ap-northeast-2.amazonses.com (c177-17.smtp-out.ap-northeast-2.amazonses.com [76.223.177.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3E8606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailserve.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=DzHTOroX;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=qeUqUVPa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796899578;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=MAs3N/pmdGYa/4z/76qZZiCp1RynV+mKvRQHWTxvPAE=;
	b=DzHTOroXMxp3JNWizHEA3x6yq2gyM+lFeLQ7k1bjFq2bWG0CnNdl8q2GKPnHi/MN
	fiJc6KYkSjZjEn9m+4cnU/KzDrdl3Y6VZPaMuPe6mNLz/zZdYDoDrLWjmQRrVqbTxW4
	JUsgYSH/jOV1xVao+rbeaahkOiWN3/7wR13yEaw6CMlMOSMJc0BezVA5Mo8u0zbW745
	aaOJrCjAcZJVEDShMpVu5K/xnj8dX3QhIXEgVY+GvRmaWhZ9QLxNGfmYEpp81caV1ma
	yjlho4s0bDZ+PRUMecubMZ8M4S+9ydbPzVdZWLeAIaKdVPcRZX8yh4LDt3LKr8mK8SY
	klGCqw80pQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796899578;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MAs3N/pmdGYa/4z/76qZZiCp1RynV+mKvRQHWTxvPAE=;
	b=qeUqUVPahSu6gGvBt0ch6YNiorG1ROsi6AseU3fhKXZ2qBOz2luJlWhGzLPeGXrj
	4wJ6FDWBWmtYomWzVnny9FdeQRNwDUKs4651HOyBTsoLMAxPB4uM/2yQtnaPDGU/zGP
	+cCT8WaKeiOkO/42iYWYdYm1Jfs7oNRffy3zJ/WM=
From: Account Team <account@chinamailserve.com>
To: linux-bluetooth@vger.kernel.org
Subject: =?UTF-8?Q?Your_AWS_account_is_scheduled_for_suspension=E2=80=8B=E2=80=8B?=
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
Message-ID: <010c01a25f8fa3b6-fbd2b647-2777-424e-9d75-dadc1297446a-000000@ap-northeast-2.amazonses.com>
Date: Thu, 10 Dec 2026 10:46:18 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.10-76.223.177.17

Hello,

We were unable to charge your AWS account for the current billing period. T=
he account is scheduled for suspension on 20 December 2026.

Sign in to your AWS console to complete the payment and keep your services =
active.

Kind regards,
Account Team

https://us-east-2-account-notice-93c5.s3.us-east-2.amazonaws.com/billing/ac=
count.html
=E2=80=8C=E2=80=8B
