Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978698;
	b=HCqBHfRM2OkiO356n4LfBdJDs5MGARnPo/UTqCgI2dcZ0Kx2LqI+Fu8o6etfqr5njosE
	 ikM+y2JsapqoMkcbxCN2ej737wjLxYhBHIy1M96wHKoWaL0VbNpsys9gJchkj03upMI1A
	 PmLd+5ndMKF2PgVDhCDcF0k6nIzuPHYDeQbEr7lQUya3GgTSKhraRq0sNtVl/13Uiyadh
	 WTRGkAhFn/n6hrhxgCo5dTCoxEtgvnk7YVM3rugqJN2mdAn3zeoF1uougZS4zsKB6+K5t
	 Bn6jor0QUWqBAd7FOzXTyoPYPVPsEUrbyeVEevYu9JJ3IBXN02drFmfwM0CqniqOO+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S/MkVA9iPouIRdrk/8ZNqb2KEZy0ugSWMuCVpOYCIXI=;
	b=VZjx24J4bnRu4l8WVDRKAGNJhBxf8PUnBsKNBCm7MW2tpI/qsVZEqTkr18JwqZOWsXyO
	 UYEHiMksFFn1zFieNjqBGtPDyT3yploUrWCLRmNNony12I3uWBNTsBZBy4h21RID0OE98
	 TvdpaoLyN5jtwQGM7rtiqOsn5VjUGupmyVWhmaEDnRVscIvjSbBuZtCpfiU4RZLSHPXzK
	 r83+1xE+t3URhvZV284UrdozMCdmCMc+q9oesAdrBhaBB/E+Rq+es+pZ5PLjeSsQBU7BH
	 rzIlaTwWmLcfHbCaqJjlWIOrVoe6dKxkMJkxGjz4MSE2t1o6vKo3i9qreYJq7IfQsNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GATyQmNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A41606A31A;
	Tue, 22 Dec 2026 22:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GATyQmNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5306E1F000D9;
	Tue, 22 Dec 2026 22:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978698;
	bh=S/MkVA9iPouIRdrk/8ZNqb2KEZy0ugSWMuCVpOYCIXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GATyQmNAD3CyA7dPvr+usFIQaj6HuqTg6yB7Oxm1mKJgfa0aRGtWunPIEKAH6ygX0
	 BGf8jvrW/arHddE+kFYH/SX/nSHchdof9l295OFkSEV8QsCKU/qgYKvqkZI8ze1ECH
	 r3aEBWr6brPmwPeOhA0YeM2gsbBKnKwG1UkTl0O6NGxOXPIvToYTeuJj8Bvh8Cfy5L
	 NwszAoa0t6jeAVn25YHrIqxtompaXVXnTsV6AgiDad/dJTXf2u8gLQuB2rIWrLT1Dr
	 3xHOJxx7hOMmmnJU1gxk0wGhY8TvyeKu2NoBit1opyCH1wVvm9Au4Y2QyNB2wh5B3H
	 2rqUQQmNPtf9w==
Date: Tue, 22 Dec 2026 15:31:33 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jakub Kicinski <kuba@kernel.org>, pabeni@redhat.com, willemb@google.com,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Subject: Re: [GIT PULL] Networking for v7.5
Message-ID: <20261222223133.GB182344@ax162>
References: <20261220222308.3384451-1-kuba@kernel.org>
 <20261221185453.GA3464525@ax162>
 <20261221114912.0eb5b8db@kernel.org>
 <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
 <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>

On Tue, Dec 22, 2026 at 09:15:14AM -0800, Linus Torvalds wrote:
> Ok, I did something different and - I think - simpler.
> 
> But it might be garbage. So please check out my merge and call me
> names if it's broken.

Looks good to me from a build standpoint, my LLVM 23+ build are happy.
Thanks!

-- 
Cheers,
Nathan
