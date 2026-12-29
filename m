Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564096;
	b=yAgUiXSwZ6S5+44a4OYPXxflnWnpcpP3uV0FQZIc3mP7sSBNgrUp6Bn1gvhgn5ZFUOFg
	 AnNdlaXdvye5q3+B3p8DZciPUbcH5UOcjt8wA53mFelZukk2KK0rWNeN/LgeMBcopN+IZ
	 JYQKjGneYBCFN0QvVPv92pH1zwFs4OCIOYelMfYs0EoU2uAxJStoNOTy4FhuaOnnJYHID
	 Wh0mC9RWxpNjLsVvhERrP3G7qh/Pm05l+5Pw/X/RyOsSErAiiDkP5iyUfwXyflq99U7v7
	 RCp3lCQo22kiCbgDX2dLfxsxshZsbqHKhSAodPBo17wu2hTllz36YoliQZ+Ot8ngcSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564096;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Dry/5xhxy4PV+IaVvfYQJZ83c54BG5STsoIr+FFkeds=;
	b=qDvZlYeuWuugl/9VKDUhpEYiw+mbBNiD48b+DcQ0J0hAYt+3guz7Y7P3NxY5pbroeFYi
	 s55mItZ8g9a328cdDD3fpjf/gpW5+GFjkytJVBBo4LwTskUe1f0j7ssznW9apMpiYAFQ3
	 gwuzWHOehjXgjAk1pcUPLPIh7/RyWhN7dG6KtUVqWAbkokRUzppi7jjL+on4uVNEHrWJA
	 dvHaeYSq5vspwERi/zvT4Bnk9hm0Ec3+M01Mc7fKjirCETPtvBCC6oFysMfnnVO9G3ymg
	 m4D/GTMV9Ap0ZFIrHX0X0VAHv8o372hefdE0MvWQfemcuhXXxQcqZ4YdkKyWPJ0uLtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=FHFK1IwY;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=kUG1SOmS;
	arc=none smtp.remote-ip=54.240.48.189
Received: from a48-189.smtp-out.amazonses.com (a48-189.smtp-out.amazonses.com [54.240.48.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520F2606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 17:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=FHFK1IwY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=kUG1SOmS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798564095;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Dry/5xhxy4PV+IaVvfYQJZ83c54BG5STsoIr+FFkeds=;
	b=FHFK1IwYsIvyl9rJVLhSKdb9Gz4BwYmfjkBiJP0/myNBCWWG8gYzhb86NpzN9OpV
	m+cLHugI6LWzlOFjpBDUsJt6Tudn2pW7nIuDFTdWql+fUQtdiFYKo95bqG3ak8cJqUz
	aX0yBTOZpUNPQsTD/YtmLdBceFLNKHkikw2YBJDs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798564095;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Dry/5xhxy4PV+IaVvfYQJZ83c54BG5STsoIr+FFkeds=;
	b=kUG1SOmSsZnnL57o83HWcQuPWqdNisVW5G0Fz/ElV6FsLkkSovK22XiaqWT4+Fmo
	M66t7gWE+5dhN9hi6jrpwLpnt7BuQi6nUjGJgcy7OidvUoi94ys8ncZlLqfb99f9WhZ
	UZf7VSUdxdG3Ck6EAed4bi3m8hI+LPtAq2xSzDlg=
In-Reply-To:
 <010001a2bf784601-c6e0d6be-4528-49b7-b93d-e7b5274f4c1d-000000@email.amazonses.com>
References:
 <010001a2bf784601-c6e0d6be-4528-49b7-b93d-e7b5274f4c1d-000000@email.amazonses.com>
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com
Subject: Re: [PATCH BlueZ 3/3] midi: Send one MIDI event per packet
Message-ID: <010001a2c2c624d9-c8d5f48b-acc1-4764-9955-6322288582e7-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 29 Dec 2026 17:08:15 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.QlEIz1dpwWdVJProZ9oteN00OC4RP4aREVQL5JIpKhreRJ8aLpWI3Q2r0qCOXrPwnNwrJBdLydH72SKd0bSoxT9BYuiPd1Nho6YZlP1oaq0yp06Uk3q7rhcZRmi2vZb2ZyeMBFd3nW/BaTkl5DaXnpLnsdL9E8ECqiylNK5jy2s=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.48.189

Please drop this patch. I had only seen the problem on 5.72. On current
master the FP-E50 plays chords sent with running status, so it is not
needed.

Jarrah
