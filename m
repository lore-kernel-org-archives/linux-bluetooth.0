Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907433;
	b=npH9Cgr1EE27dWg8GJGcbb4mg7jwSN9XD2V/gF0/DuuhH2G51E74QvmzZZuz+KSqH3uk
	 hszjZZTEgDiBYyL+2nMFN7A5d3n+3rSgqW8lD2EXts/NegNJj0sNRb9JeTYV4n4aBXGEh
	 0PcZ85O4Rm9gET9dfhIsyQWkH6Z9uM0QDDp3YmoGrjlzgtfp4O0fZSdL/vW25o08oTf4p
	 BGx2RA39ycuVADknToFn0t5tKhw1TV/U1GVtU4XsxSvcru+7uUHMbc8a/B09R8v2bucv1
	 dJDCRN4OUypmg+VIeDwecbGWUvAcpugeWIoq5ajpN6i7IgvQEWL1x7gmgTGMTACGK7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BwYLLWrrgYsqHPqeJ6q0QbmTz1LeSBdbhvH7C9wVKg0=;
	b=gT3/aJ6yh+9EerZHN/PZf5GZFtbgPQl7Og2495DtXbRbWA1oI5kaNO5XHSNSHFntguxC
	 tF7GUPCbCuidTeGiq5kIdNxBkU2vy7p3dLFp411SQSImaZv/hYNxTGYdO7LIdBHLRTd6n
	 qazvotBvUCmM5BlL8hckUJo2UDZ6mRSKiSZVF21c2vLKFSM6VzbnF2tgmsY6gTN+AGKU6
	 3lnt9CUyqqbrrhWr9WXGCrEr8iSXKuhAJW9fScfIBZ1YKyMTxoE55ibPG4MdSQTCk/H4Y
	 37uyJcoQBMg+P6upK2IlV91Hul+moZCLW2XNcqYXBFZC8Uh8exq1y3qxyavgycLLicA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeAwWVDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD091606A683;
	Sat,  2 Jan 2027 16:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeAwWVDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCCB51F000E1;
	Sat,  2 Jan 2027 16:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907433;
	bh=BwYLLWrrgYsqHPqeJ6q0QbmTz1LeSBdbhvH7C9wVKg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MeAwWVDAximO5ZVejQJ9aqerRatHcqX6AIfbb3OJVR/eQRFPbXNCGswUpykwTnQvv
	 L/gfuaAXM1W8BFQNvRVaQHTt2sM0gbJ/oEjZ6bBcInxbOX1+wK5H+LVXgAORZwcVvs
	 bNEYvbw+SBFUJgvVGvfZch/7mALrFvH1Gn5znahUy5wwV7jtaeU640eRsCYxq/Vp9Y
	 ORKe48DUJOTdKJ2ShfWxIX1h6P6EK+LZweDjOgr2Zaf5lXQIInb/aEUq1Vlrg+zIaF
	 21x1hviyZkKUD6kJedGCzmU5wGe/McdhY10As8zAQfNJLRp2GK8T9YuZpagD5bH+Yj
	 oUqwTcjYrwenA==
From: Sasha Levin <sashal@kernel.org>
To: Yun Wang <arsenova@a7snv.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	ZhaoJinming <zhaojinming@uniontech.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: Re: [PATCH 6.1.y v3 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Date: Sat,  2 Jan 2027 11:30:08 -0500
Message-ID: <2027-01-01-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101130909.3415159-1-arsenova@a7snv.com>
References: <20270101130909.3415159-1-arsenova@a7snv.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Jan 01, 2027 at 01:09:20PM +0000, Yun Wang wrote:
> These are the backports for 6.1.y, on top of 6.1.197. v3 fixes the race
> in patch 3 that Sashiko found [1].

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
