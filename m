Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621315;
	b=4PQZZ/D+URjgrE/85s/3w1axK8V0AQkDwqCeSJUZveDh3JWKy824mX7i8kffF21hIOAL
	 CHY/GrhPOOrlsXd34k3mcAsPp/OZQkvYFGd1ZSEnFzUiPwQWZOqog6xQwm7ZQYwffchPY
	 9hmPf4+9BinjP0rLoLvb3+ZjUNrXigtC7XhK0Y9pJC1ZZUtx+XPK1rwKqH5WDV+ZYz7gf
	 a2wZdF/OAi9Ut2GI3JO/5XCyLNXaTMGU2kFFpm4YuJj5YnuZklcD+xVCG4IB/c2bADm4d
	 Q33UxMUAFr8F85aI5XwYlg72TpXIwcHhItzwYWo2SgSiZPfqe6rTPNWOBf4FTZ1t0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=wWv19PPhEfkOUKAK6hu/u7Muzsbyz8r6jjHVkGGrtrY=;
	b=pH/ildtZ27u0CE66/OrUhJ3wRRB/GqJTzP1tuFqXfzAfXdvGfZpfm6cTHQN1yrV7co3C
	 OgLkic+xwN4ces8CwmgH1BQsfNsDjtfJK6TYC90kMN0ulsEoUWDRMWs3bOxqPKV+QNAjx
	 H4M/SOiJhUoh2LIA2j1LrF/KoSEVdYG5jFayYnRaBheSAQVSVMif7isL9IqFalbg831ia
	 EBaD5j+1xIEmnXQF9Pz0cZcGVIx89A8zzL4eq9wLdJmym8u4sAMqdGFgLCD9juApCsFSc
	 gaWlfAh9qi94q6sr7VAEkB9R5CtLhZpynu6qj36Q2zru5k+/5kaQBOr+kWgQTP53kXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMAzgXoz;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629A1606A333
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMAzgXoz
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3729064eec.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621314; x=1798226114; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wWv19PPhEfkOUKAK6hu/u7Muzsbyz8r6jjHVkGGrtrY=;
        b=dMAzgXozjoeL54WE2uf0wd8TtfVHHde+pwjRySU96Erz5lGDDIX3KkrLUivPlGxspZ
         FfJyHtq/YgIxKvykjSykLkBI923qmpUDaAJYt8Jp5UkCODaIQLUs/Ah7XzADaDptYD8E
         Vam97aAgQINtC8EEXN3bBjkG+Ps5PQGd7QTqvpksXffgGiugalRtx6kSQvsIvzFIBGDI
         g5wOj3+z7WbGaTwOfLyXszNfq52blZJocuH3q/F7tFzT83t1P+aYJHXizBnqzyWRWc2h
         ATGMaSWiEi1of0nd0z/3hAkk3mwSjmTOuL0jy2mLso4TGhDXvuwN/GThiPn6jHQxbBdD
         cXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621314; x=1798226114;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wWv19PPhEfkOUKAK6hu/u7Muzsbyz8r6jjHVkGGrtrY=;
        b=n1QbMTUwxKTrDU6OhSKv0OBmB6j+TYF2vpsksqWkeqk1PoSHK+aD/uzeWS78p45+Fi
         aON3+y1dp3QoeYmXc2aDYNZvQnd6NaVUWWqZ3hHasCWREkSiyMPgsNym9v8fyYQM2/1n
         /T6IXj82rSSMBhOg2IgozoiDyN3lPmHsX3nn26ANgRlXdQRmwLp3uG0yWD6d+4msWySo
         3lzNL5EZclX6o/NSkWT9JpfafDTRVWVBDxU9nQzVTUnhXesWMYDlJIUpjaajHRIA8LoM
         a8ljt6Ws0FVzDCx07ktAdu1RlKUhv6eGVTvrOOg+RxUhROfz7DyQ5LM6QfA/vkZDwJNB
         05IA==
X-Gm-Message-State: AB4q+uFHY1cUb4dyT1O2S/Uv9E1cJoMo2Aanl+O5AALykCOGBbvHG3zY
	T1z1+dDl1UW2/ebxAPyAoifCL3b4mcILiVZKdPKDRslC/uzDE1X3c7iFNOsjbw==
X-Gm-Gg: AZFdTZfklLYovu5oJ6/UoME0wt/FPLu84GREC9dj5Itqn/IQYnqDT/KaHL0kGPeaG99
	omU4xAqWT2qAK8x5DdpiasfFNPx4JDY8eZxGVHQKL4XXblS6SEhuYgWEBHiI+tqw6usqJ3Hi7hf
	AHU4xib02HMQL6mQRJBiz+LYedHQnURbq8ac1T3mlAVZMQQyWuYhZj2JTsK3PjvEQTEQAxZrLwh
	kAfM+Vqo0Z33upa0TkgpujVyzUkKx5sFBKhyk3O4OdIvGbOJ9axehTnr7rONEfnzP/etS7akh2s
	UZY92rbV1UAgC2b/09SmoC/Wncj+zNcBtoPbdAWQa0+iZgsrK6Bfl2MHxxxiB62IwR1JfPUx31J
	5vq4TpxL1a/QDTPhiIlJ6gjtdXDkO1KxuVEi0X02ianNs8EUcnpqm2uVc3LQJoppQKDw9Q4KUaq
	wRF+F9UFIb01qyjwXs+/EPtoYqTyjlFLB6rvk82nHuWhLKdvL1tnRmeFQYvyi6FOjjoEMWKYTNH
	1qmfyx85T9YJDQcOk15pPd0xTd+OoXYJb9AxwuaYQo70vydqdzM8VlfVZeQgq72pCA6EBGXNHNX
	Jf19yUI=
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a725f02ccmr8781959eec.20.1797621314111;
        Fri, 18 Dec 2026 11:15:14 -0800 (PST)
Received: from [172.17.0.2] ([20.172.111.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm34675633eec.27.2026.12.18.11.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:15:13 -0800 (PST)
Message-ID: <6b258641.fe5e9244.1863a2.ef70@mx.google.com>
Date: Fri, 18 Dec 2026 11:15:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6252878697707283372=="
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
To: linux-bluetooth@vger.kernel.org, k.samburskiy@omp.ru
Subject: RE: [BlueZ] profiles/audio: Add missing null checks
In-Reply-To: <20261218151836.1289207-1-k.samburskiy@omp.ru>
References: <20261218151836.1289207-1-k.samburskiy@omp.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6252878697707283372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248179/

---Test result---

Test Summary:
CheckPatch                    PASS      0.62 seconds
GitLint                       PASS      0.45 seconds
BuildEll                      PASS      14.10 seconds
BluezMake                     PASS      183.97 seconds
MakeCheck                     PASS      3.43 seconds
MakeDistcheck                 PASS      104.07 seconds
CheckValgrind                 PASS      98.84 seconds
CheckSmatch                   PASS      180.39 seconds
bluezmakeextell               PASS      62.40 seconds
TestFunctional                FAIL      1493.02 seconds
IncrementalBuild              PASS      180.46 seconds
ScanBuild                     PASS      616.51 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bap_unicast_inquiry[inquiry-hosts28-vm3]: failed on setup with "pytest_bluezenv.rpc.RemoteError: load failed
    Remote traceback:
        Traceback (most recent call last):
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/rpc.py", line 102, in server_stream
            result = method(*msg["a"], **msg["kw"])
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/env.py", line 238, in wait_load
            raise RuntimeError("load failed")
        RuntimeError: load failed"
FAIL functional.test_bap::test_bap_unicast_inquiry[inquiry-scan-hosts28-vm3]: failed on teardown with "pytest_bluezenv.utils.SanitizerWarning: [btvirt] ==216876==ERROR: AddressSanitizer: heap-use-after-free on address 0x7bfc9d5eb318 at pc 0x5594de448dea bp 0x7ffd1e4f9c10 sp 0x7ffd1e4f9c00
    READ of size 8 at 0x7bfc9d5eb318 thread T0
        #0 0x5594de448de9 in le_big_sync_lost emulator/btdev.c:7835
        #1 0x5594de44908e in le_big_terminate emulator/btdev.c:7879
        #2 0x5594de449da7 in btdev_reset emulator/btdev.c:716
        #3 0x5594de449da7 in cmd_reset emulator/btdev.c:753
        #4 0x5594de476a25 in run_cmd emulator/btdev.c:9605
        #5 0x5594de494050 in default_cmd emulator/btdev.c:9672
        #6 0x5594de49f51a in process_cmd emulator/btdev.c:9763
        #7 0x5594de49f51a in btdev_receive_h4 emulator/btdev.c:9901
        #8 0x5594de423877 in client_read_callback emulator/server.c:209
        #9 0x5594de423877 in client_read_callback emulator/server.c:113
        #10 0x5594de4e3146 in mainloop_run src/shared/mainloop.c:125
        #11 0x5594de4e5a6a in mainloop_run_with_signal src/shared/mainloop-notify.c:196
        #12 0x5594de4201c9 in main emulator/main.c:417
        #13 0x7fbc9e610600 in __libc_start_call_main ../sysdeps/nptl/libc_start_call_main.h:59
        #14 0x7fbc9e610717 in __libc_start_main_impl ../csu/libc-start.c:360
        #15 0x5594de421044 in _start (/home/runner/work/bluez/bluez/src/src/emulator/btvirt+0x156044) (BuildId: e81c2df6b8b1b5d9ad5e181b2f1866057bb860f3)

    0x7bfc9d5eb318 is located 8 bytes inside of 48-byte region [0x7bfc9d5eb310,0x7bfc9d5eb340)
    freed by thread T0 here:
        #0 0x7fbc9ef4e3ff in free ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:51
        #1 0x5594de47d99f in cmd_big_term_sync emulator/btdev.c:8067

    previously allocated by thread T0 here:
        #0 0x7fbc9ef4f60f in malloc ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:67
        #1 0x5594de4d56c5 in util_malloc src/shared/util.c:46

    SUMMARY: AddressSanitizer: heap-use-after-free emulator/btdev.c:7835 in le_big_sync_lost
    Shadow bytes around the buggy address:
      0x7bfc9d5eb080: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fd
      0x7bfc9d5eb100: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
      0x7bfc9d5eb180: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x7bfc9d5eb200: fa fa 00 00 00 00 00 00 fa fa 00 00 00 00 01 fa
      0x7bfc9d5eb280: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
    =>0x7bfc9d5eb300: fa fa fd[fd]fd fd fd fd fa fa fd fd fd fd fd fa
      0x7bfc9d5eb380: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x7bfc9d5eb400: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x7bfc9d5eb480: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x7bfc9d5eb500: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x7bfc9d5eb580: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
    Shadow byte legend (one shadow byte represents 8 application bytes):
      Addressable:           00
      Partially addressable: 01 02 03 04 05 06 07 
      Heap left redzone:       fa
      Freed heap region:       fd
      Stack left redzone:      f1
      Stack mid redzone:       f2
      Stack right redzone:     f3
      Stack after return:      f5
    ..."


https://github.com/bluez/bluez/pull/3076

---
Regards,
Linux Bluetooth


--===============6252878697707283372==--
