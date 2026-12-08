Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743470;
	b=30C4+LROfOr4ndXpEMuR4s71M5zq4erk2EN57if0+3Kfo60fcOA3xOjU09+rQzKkePx8
	 gXifqMRVEOjUlCti+ZQiCFJoMKUva09UIS/tkAJeBMbvgl6bxepSnVc+6+p1qTaPV/yLf
	 bXUFMYQlXd962BNFw9yomYG9w7fKi3xQkJqaupTWW8Z638i4djdJwnp8RRThPVKQHK6JD
	 ++7z1DvmGyDQDAq7l9BMtXwPcJJw/SUKdK3Ci35hVzw1JmBoL43OXZkt3atIIfjPTJOJs
	 SoGK3qraDImCzNEivW/D+ay9b6ATXyCdnMAM6hxv10uoqXF5AXLgDad2trjq2RXK31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743470;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mtas3SJD+q/snEz7cRmnl0PCC2ztTKKwdKEg7o1GrL4=;
	b=Q5U5ojGgLyDL5tQdcw2DycjguUNjWxrkg0qn8HlyTqBR8Fv65T1gxva/kMpPZQunTlLg
	 QYhghfjdQOSlauKC0un0SSg7AruTv9NfYPALLOZqV2bjBs3o10T+HU+iFaW+qvuhM+OVl
	 Ydr+9K5f/2URjChgBymPUa6n6aq0iaj6w59RvxiZZwkVCB0/tczR6rj6xMbzAtTsiemKc
	 aiY+s2H1qC7kKG1n4NjJUnbsulgEMg5H5DwXipXtf6590hQZzS32UckWki7/HhQ8JhiIU
	 LsHOpHkJdtVWXsTeHYnxn7LbjHL8MR4h1sVq0aXQlnZD13IKNq29W58jx3NYrzUjOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvtrO+ar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7C355606A31D;
	Tue,  8 Dec 2026 15:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvtrO+ar
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4AC861F0092B;
	Tue,  8 Dec 2026 15:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743470;
	bh=mtas3SJD+q/snEz7cRmnl0PCC2ztTKKwdKEg7o1GrL4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hvtrO+arS0kt+6vAqMDszJAp6AwKkKXKMTFKxo6A+iLvwIJTe1sU3RXd910hiiRod
	 HBIAZ1sPRsFHB/LiDK97Uv0+lU+OwT6JwhyIkHVY3K34gRxXb8nPEWN1p9reoZsHwz
	 kUuSeQiABp0x6FU5xe9VBKnaU7cHd41MxcPFjjQBkRi9oLX7LfAtqA+aU5rdRkSdRQ
	 pxHtPQ17ePzjxxWAicMSDvYWOOw+CvNW0B5c33NbH9gNfWwWYxWEr8ovK7PdSjK69a
	 laAWmpHVt+tWe+vrB7RMs6AZjHRbpHTvZducwSZNbjEMszO9yeVHN5rdEeG8eKcaRI
	 OvN2LJtM2TuLA==
Date: Tue, 8 Dec 2026 16:24:26 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Michael McAllister <me@michaelmcallister.org>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, enderaoelyther@gmail.com, 
	linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	lumag@kernel.org, markus.probst@posteo.de, mka@chromium.org, 
	phone-devel@vger.kernel.org, quic_bgodavar@quicinc.com, shuai.zhang@oss.qualcomm.com, 
	zhaojinming@uniontech.com
Subject: Re: [PATCH v4 0/4] Bluetooth: qca: Power off WCN3950 safely
Message-ID: <rmj4fkw5vfcm2zjuy2xaqhakapuazt76fikdjwtcmarrf32rzc@2dcqqxp5ffvx>
References: <179484638195.54009.1916641645532262287.wcn3950-poweroff-v3-0@michaelmcallister.org>
 <hvwqozj3r7n7igxw5qogu7xxya4fkhqanb334sroj37ufzdizu@qarvtlkkulmj>
 <179571958163.81221.3368253997777320112.wcn3950-poweroff-v4-0@michaelmcallister.org>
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
In-Reply-To: <179571958163.81221.3368253997777320112.wcn3950-poweroff-v4-0@michaelmcallister.org>

On Thu, Nov 26, 2026 at 06:59:41PM +0000, Michael McAllister wrote:
> Hi,
> 
> On my Moto G10, turning Bluetooth off leaves its four regulator votes
> enabled. This series adds the missing WCN3950 power-off handling and fixes
> the UART teardown ordering needed to send the pulse safely.
> 
> I've split the unregister/TX fix out as requested and rebased these four
> patches onto the current Bluetooth tree, including Zhao's flush and close
> changes. This series depends on that standalone fix.
> 
> Tested as a module backport on my Moto G10 running 7.2.9: six Bluetooth
> off/on cycles and driver unbind/rebind with Bluetooth both off and on.
> The four regulator votes dropped to zero on every power-off, and Bluetooth
> came back on each time. One firmware download needed a retry and recovered;
> the original driver also needed retries in the same six-cycle test.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Please send new iterations as separate threads, not replies to previous
ones.

Bart
